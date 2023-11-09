"""Material utilities."""

import os

import pyqrcode
from sqlalchemy import desc
from sqlalchemy.exc import NoResultFound

from app.models import Material, TypeLOV
from config import Config


basedir = os.path.abspath(os.path.dirname(__file__))
assets_filepath = os.path.join(basedir, "assets/")


def _get_prefix(spec: TypeLOV.specification) -> str:
    """
    Gives the prefix corresponding to selected specification.

    >>> TypeLOV.query.filter_by(specification='AMPLI / SPECTRO').first().prefix
    'AMP-SPE'
    """
    prefix = None
    specification = str(spec)
    print("SPEC : ", specification)
    _type = TypeLOV.query.filter_by(specification=specification).first()
    print("_type : ", _type)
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
    print("Search : ", search)

    try:
        _ref = (
            Material.query.filter(
                Material.reference.like(search)
            )  # pylint: disable=no-member
            .order_by(desc(Material.reference))
            .limit(1)
            .one()
        )
        if _ref:
            ref = _ref.reference
    except NoResultFound:
        ref = prefix + "-00"
    print("REF : ", ref)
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
    # if last_number != 0:
    next_number = last_number + 1
    reference = f"{prefix}-{next_number:02d}"
    return reference


def create_one_qrcode(_id):
    """
    Crée le QRCode d'un Material pointant vers sa page d'édition.

    Parameters
    ----------
    _id : str
        Id du Material dont on veut créer le QRCode.

    Returns
    -------
    str
        le nom du fichier du QRCode ('qrcode/material_id_N.png').
    """

    filename_thumb = f"qrcode/material_id_{_id}_thumb.png"
    filename = f"qrcode/material_id_{_id}.png"
    filepath_thumb = assets_filepath + filename_thumb
    filepath = assets_filepath + filename
    url_qrcode = Config.URL_SERVER + "material/details/?id=" + _id

    qrcode = pyqrcode.create(url_qrcode)
    qrcode.png(filepath, scale=1)
    qrcode.png(filepath_thumb, scale=1)
    return filename
