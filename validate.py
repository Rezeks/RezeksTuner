"""Проверка плейбука перед сборкой и вывод полного плана действий (dry-run).

    python validate.py          # проверка
    python validate.py --list   # проверка + список всех действий по порядку
"""
import sys
import xml.etree.ElementTree as ET
from pathlib import Path

import yaml

ROOT = Path(__file__).parent / "src"
CONF = ROOT / "Configuration"
EXE = ROOT / "Executables"

ALLOWED = {
    "registryValue", "registryKey", "service", "scheduledTask", "appx", "taskKill",
    "run", "cmd", "powerShell", "writeStatus", "task",
}


class Action:
    def __init__(self, tag, data):
        self.tag, self.data = tag, data or {}


def construct(loader, suffix, node):
    tag = suffix.rstrip(":")
    data = loader.construct_mapping(node, deep=True) if isinstance(node, yaml.MappingNode) else None
    return Action(tag, data)


yaml.SafeLoader.add_multi_constructor("!", construct)

errors = []
plan = []


def load_conf():
    tree = ET.parse(ROOT / "playbook.conf")
    names = set()
    for page in tree.getroot().find("FeaturePages"):
        opts = page.find("Options")
        n = len(opts)
        lines = (page.find("TopLine") is not None) + (page.find("BottomLine") is not None)
        limit = {0: 4, 1: 3, 2: 2}[lines]
        if n > limit:
            errors.append(f"playbook.conf: {page.tag} содержит {n} опций, допустимо {limit}")
        page_names = [o.findtext("Name") for o in opts]
        default = page.get("DefaultOption")
        if default and default not in page_names:
            errors.append(f"playbook.conf: DefaultOption '{default}' не найден на странице")
        for nm in page_names:
            if nm in names:
                errors.append(f"playbook.conf: опция '{nm}' объявлена дважды")
            names.add(nm)
    return names


def walk(rel, options, depth=0, seen=()):
    path = CONF / rel.replace("\\", "/")
    if not path.exists():
        errors.append(f"!task ссылается на отсутствующий файл: {rel}")
        return
    if path in seen:
        errors.append(f"циклический !task: {rel}")
        return
    doc = yaml.safe_load(path.read_text(encoding="utf-8"))
    for i, act in enumerate(doc.get("actions") or []):
        where = f"{rel} #{i + 1}"
        if not isinstance(act, Action):
            errors.append(f"{where}: действие без тега")
            continue
        if act.tag not in ALLOWED:
            errors.append(f"{where}: неизвестное действие !{act.tag}")
        opt = act.data.get("option")
        if opt and opt not in options:
            errors.append(f"{where}: опция '{opt}' не объявлена в playbook.conf")
        if act.data.get("exeDir"):
            target = act.data.get("command") or act.data.get("exe") or ""
            token = target.strip().split()[0].lstrip(".\\").strip("'\"") if target.strip() else ""
            is_script = token.lower().endswith((".ps1", ".cmd", ".bat", ".exe"))
            if is_script and not (EXE / token).exists():
                errors.append(f"{where}: файл '{token}' не найден в Executables")
        if act.tag == "task":
            walk(act.data["path"], options, depth + 1, seen + (path,))
            continue
        plan.append((rel, act))


def describe(act):
    d = act.data
    opt = f"  [если выбрано: {d['option']}]" if d.get("option") else ""
    if act.tag == "registryValue":
        if d.get("operation") == "delete":
            return f"REG  удалить {d['path']} -> {d['value']}{opt}"
        return f"REG  {d['path']} -> {d['value']} = {d.get('data')} ({d.get('type')}){opt}"
    if act.tag == "registryKey":
        return f"REG  удалить ключ {d['path']}{opt}"
    if act.tag == "service":
        what = f"тип запуска {d['startup']}" if d.get("operation") == "change" else d.get("operation")
        return f"SVC  {d['name']}: {what}{opt}"
    if act.tag == "scheduledTask":
        return f"TASK {d['operation']} {d['path']}{opt}"
    if act.tag == "appx":
        return f"APPX удалить {d['name']}{opt}"
    if act.tag == "taskKill":
        return f"KILL {d['name']}{opt}"
    if act.tag == "writeStatus":
        return f"---- {d['status']}{opt}"
    if act.tag in ("run",):
        return f"RUN  {d['exe']} {d.get('args', '')}{opt}"
    cmd = (d.get("command") or "").strip().splitlines()
    first = cmd[0] if cmd else ""
    more = f" (+{len(cmd) - 1} строк)" if len(cmd) > 1 else ""
    return f"{act.tag.upper():4} {first}{more}{opt}"


def main():
    options = load_conf()
    walk("custom.yml", options)
    for f in EXE.glob("*.cmd"):
        raw = f.read_bytes()
        if b"\n" in raw.replace(b"\r\n", b""):
            errors.append(f"{f.name}: нужны окончания строк CRLF")
    for f in list(EXE.glob("*.ps1")) + list(EXE.glob("*.cmd")):
        try:
            f.read_bytes().decode("ascii")
        except UnicodeDecodeError:
            errors.append(f"{f.name}: должен быть в ASCII (PowerShell 5.1 / cmd портят кириллицу)")

    if "--list" in sys.argv:
        for rel, act in plan:
            print(describe(act))
        print()

    print(f"Действий: {len(plan)}, опций: {len(options)}")
    if errors:
        print("ОШИБКИ:")
        for e in errors:
            print("  -", e)
        sys.exit(1)
    print("OK")


if __name__ == "__main__":
    main()
