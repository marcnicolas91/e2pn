"""Material utilities."""
from sqlalchemy import desc
from app.materials import Material
from app.e2pn_models import TypeLOV


def _get_prefix(spec: TypeLOV.specification) -> str:
    """
    Gives the prefix corresponding to selected specification.

    >>> TypeLOV.query.filter_by(specification='AMPLI / SPECTRO').first().prefix
    'AMP-SPE'
    """
    prefix = None
    specification = str(spec)
    _type = TypeLOV.query.filter_by(specification=specification).first()
    if _type:
        prefix = _type.prefix
    return prefix


def _get_last_reference(prefix: str) -> str:
    """
    Get last reference for a given prefix.

    >>> _get_last_reference('AMP-SPE')
    'AMP-SPE-02'
    """
    ref = ""
    search = f"{prefix}%"
    _ref = (
        Material.query.filter(Material.reference.like(search))
        .order_by(desc(Material.reference))
        .limit(1)
        .one()
    )
    if _ref:
        ref = _ref.reference
    return ref


def _extract_number(reference: str) -> int:
    """
    Extracts the integer value from a string in the format of "xxx-yz-i",
    where i is the number, and returns it as an integer.
    If i isn't a number or is missing, returns 0.

    >>> _extract_number('AMP-SPE-02')
    2
    """
    parts = reference.split("-")
    try:
        number = int(parts[-1])
    except ValueError:
        number = 0
    return number


def build_reference(spec: TypeLOV.specification) -> str:
    """
    Build a new Material reference in the format of "prefix-num".
    The prefix part is given by the Material form and the num par is
    calculated from already stored materials with the same specification.
    If something is wrong, the build reference is empty.
    """
    reference = ""
    specification = str(spec)
    prefix = _get_prefix(specification)
    last_reference = _get_last_reference(prefix)
    last_number = _extract_number(last_reference)
    if last_number != 0:
        next_number = last_number + 1
        reference = f"{prefix}-{next_number:02d}"
    return reference
