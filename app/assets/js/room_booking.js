function checkInput(input) {
  let inputAdded;
  let msg;
  if (input.value != "") {
    inputAdded = true;
    msg = "";
  } else {
    inputAdded = false;
    msg = "Problème de saisie avec " + input.name + "!";
    alert(msg);
  }
  return inputAdded;
}

function checkRoom(salles) {
  let inputStatus;
  let msg;
  if (
    salles.selectedOptions.length == 0 ||
    (salles.selectedOptions.length == 1 &&
      salles.selectedOptions[0].value == "")
  ) {
    inputStatus = false;
    msg = "Pas de salles sélectionnées !";
    alert(msg);
  } else {
    inputStatus = true;
    msg = "";
  }
  return inputStatus;
}

function checkDate(start, end) {
  let inputStatus;
  var startDate = Date.parse(start.value);
  var endDate = Date.parse(end.value);
  var now = new Date();

  if (startDate > endDate) {
    inputStatus = false;
    msg = "La date de fin doit être postérieure à la date de début !";
    alert(msg);
    start.value = "";
    end.value = "";
  } else {
    if (startDate < now) {
      inputStatus = false;
      msg = "La réservation doit être à une date future !";
      alert(msg);
      start.value = "";
    } else {
      inputStatus = true;
    }
    if (endDate < now) {
      inputStatus = false;
      msg = "La réservation ne peut être passée !";
      alert(msg);
      end.value = "";
    } else {
      inputStatus = true;
    }
  }
  return inputStatus;
}

function checkParamsForms() {
  resp = document.getElementById("responsable");
  formation = document.getElementById("form-select");
  salles = document.getElementById("places-select");
  startDate = document.getElementById("debutdate");
  finDate = document.getElementById("findate");
  var am = document.getElementById("am");
  var pm = document.getElementById("pm");

  let checkResp = checkInput(resp);
  let checkStartDate = checkInput(startDate);
  let checkEndDate = checkInput(finDate);
  let checkForm = checkInput(formation);
  let checkSalles = checkRoom(salles);
  let checkDates = checkDate(startDate, finDate);
  form = document.querySelector("form");
  if (
    checkDates &&
    checkResp &&
    checkStartDate &&
    checkEndDate &&
    checkForm &&
    checkSalles
  ) {
    form.action = "reservation/reservation/";
    form.submit();
    return new Boolean(true);
  } else {
    return new Boolean(false);
  }
}

function checkBoxTest(element) {
  if (element.checked) {
    var am = document.getElementById("am");
    am.checked = true;
    var pm = document.getElementById("pm");
    pm.checked = true;
  } else {
    var am = document.getElementById("am");
    am.checked = false;
    var pm = document.getElementById("pm");
    pm.checked = false;
  }
}

function fillFindDate(element) {
  var finDate = document.getElementById("findate");
  finDate.value = element.value;
}
