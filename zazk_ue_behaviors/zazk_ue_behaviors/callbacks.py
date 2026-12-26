from typing import List, Dict, Callable

_all_callbacks_by_key: Dict[str, List[Callable[[], None]]] = {}
_mod_is_enabled: bool = False

def register_callback(key: str, callback: Callable[[], None]) -> None:
    if not callback or not key:
        return
    
    all_callbacks = _all_callbacks_by_key.get(key)
    if not all_callbacks:
        all_callbacks = []
        _all_callbacks_by_key[key] = all_callbacks
    
    all_callbacks.append(callback)


def unregister_callback(key: str, callback: Callable[[], None]) -> None:
    if not callback or not key:
        return
    
    all_callbacks = _all_callbacks_by_key.get(key)
    if all_callbacks:
        all_callbacks.remove(callback)


def invoke_all_callbacks(key: str) -> None:
    if not key:
        return
    
    all_callbacks = _all_callbacks_by_key.get(key)
    if not all_callbacks:
        return

    for callback in all_callbacks:
        callback()


def is_mod_enabled() -> bool:
    return _mod_is_enabled


def set_mod_is_enabled(value: bool) -> None:
    global _mod_is_enabled
    _mod_is_enabled = value