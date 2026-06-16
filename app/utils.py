"""Material utilities."""

import os
import plotly.express as px
import pandas as pd
import pyqrcode
from sqlalchemy import desc
from sqlalchemy.exc import NoResultFound
import datetime
from app.models import Material, TypeLOV, Reservation, Formation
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
    _type = TypeLOV.query.filter_by(specification=specification).first()
    if _type:
        prefix = _type.prefix
    return prefix


def _get_last_reference(prefix: str) -> str:
    """
    Get last reference for a given prefix.

    If the prefix doesn't exist, initialise a new reference with 'OO' num part.

    >>> _get_last_reference('AMP-SPE')
    'AMP-SPE-02'
    >>> _get_last_reference('XYZ-ABC')
    'XYZ-ABC-00'
    """
    ref = ""
    search = f"{prefix}%"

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


def create_calendar():
    reservations = (
        Reservation.query.filter(
            Reservation.start_date.between("2025-09-01", "2026-06-30")
        )
        .order_by(Reservation.start_date)
        .all()
    )
    if not reservations: ######this will be removed after we have reservation data
      return

    list_formations = Formation.query.all()
    prev_reservation = None
    list_reservation = []
    dict_formations = {}
    reservation_count = 0
    for reservation in reservations:

        reservation_count += 1
        if prev_reservation is not None:
            if (
                prev_reservation.end_date + datetime.timedelta(days=1)
                == reservation.start_date
                and prev_reservation.formation == reservation.formation
                and prev_reservation.responsable == reservation.responsable
            ):
                prev_reservation = create_reservation(prev_reservation, reservation)
                if reservation_count == len(reservations):
                    list_reservation.append(prev_reservation)
            else:
                list_reservation.append(prev_reservation)
                prev_reservation = reservation
        else:
            prev_reservation = reservation

    for formation in list_formations:
        dict_formations.update({formation.id: formation.name})
    d = []
    for res in list_reservation:
        if (res.end_date - res.start_date).days > 0:
            d.append(
                {
                    "Resource": dict_formations[int(res.formation)],
                    "Start": res.start_date,
                    "Finish": res.end_date,
                }
            )
    df = pd.DataFrame(d)
    date_start = datetime.date(year=2024, month=9, day=1)
    date_end = datetime.date(year=2025, month=6, day=1)
    fig = px.timeline(
        df,
        range_x=[date_start, date_end],
        x_start="Start",
        x_end="Finish",
        y="Resource",
        color="Resource",
    )
    fig.update_yaxes(automargin=True)
    fig.update_xaxes(automargin=True)
    fig.write_image(
        "app/assets/image/calendrier_reservations_annuel.svg",
        width=1000,
        height=550,
        scale=4,
    )


def create_reservation(prev_reservation, reservation):
    reser = Reservation()
    reser.start_date = prev_reservation.start_date
    reser.end_date = reservation.end_date
    reser.formation = reservation.formation
    reser.responsable = reservation.responsable
    return reser
