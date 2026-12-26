if True:
    assert __import__("mods_base").__version_info__ >= (1, 5), "Please update the SDK"

import os
import sys
import json

from typing import Callable

from pathlib import Path

from mods_base import build_mod, Library, Game

from unrealsdk import load_package, find_object
from unrealsdk.unreal import UObject

from .callbacks import (
    is_mod_enabled,
    invoke_all_callbacks as _invoke_all_callbacks, 
    register_callback as _register_callback, 
    unregister_callback as _unregister_callback, 
    set_mod_is_enabled as _set_mod_is_enabled
)

__all__: tuple[str, ...] = (
    "is_mod_enabled",
    "register_enabled_callback",
    "unregister_enabled_callback"
)

ENABLED_CALLBACK_NAME: str = "Enabled"

def register_enabled_callback(callback: Callable[[], None]) -> None:
    """
    You might want to do logic when the library is enabled and the new unreal classes have been loaded and kept alive.\n
    You can check if the mod is enabled with is_mod_enabled and then register a callback if it isn't.
    """
    _register_callback(ENABLED_CALLBACK_NAME, callback)


def unregister_enabled_callback(callback: Callable[[], None]) -> None:
    _unregister_callback(ENABLED_CALLBACK_NAME, callback)


def enable() -> None:
    _load_custom_packages_for_correct_game()
    _set_mod_is_enabled(True)
    _invoke_all_callbacks(ENABLED_CALLBACK_NAME)


def _load_custom_packages_for_correct_game() -> None:
    if Game.get_current() == Game.BL2:
        _bl2_package_path = _get_absolute_path("bl2_packages/ZazkBehaviorFramework.upk")
        _bl2_package_manifest_path = _get_absolute_path("bl2_packages/ZazkBehaviorFramework.manifest.json")
        _load_custom_packages(_bl2_package_path, _bl2_package_manifest_path)
    
    elif Game.get_current() == Game.TPS:
        _tps_package_path = _get_absolute_path("tps_packages/ZazkBehaviorFramework.upk")
        _tps_package_manifest_path = _get_absolute_path("tps_packages/ZazkBehaviorFramework.manifest.json")
        _load_custom_packages(_tps_package_path, _tps_package_manifest_path)


def _get_absolute_path(local_path: str) -> str:
    return os.path.relpath(Path(__file__).parent / local_path, Path(sys.executable).parent)


def _load_custom_packages(package_path: str, package_manifest_path: str) -> None:
    _keep_alive(load_package(package_path))
    with open(package_manifest_path, "r") as file:
        data = json.load(file)
        for unreal_class in data["classes"]:
            _keep_alive(find_object("Class", unreal_class))
        for unreal_object in data["keep_alive"]:
            _keep_alive(find_object("Object", unreal_object))


def _keep_alive(unreal_object: UObject) -> UObject:
    """Set an unreal object to not get garbage collected."""
    if unreal_object:
        unreal_object.ObjectFlags |= 0x4000


mod = build_mod(cls=Library, on_enable=enable)
# rlm zazk_ue_behaviors