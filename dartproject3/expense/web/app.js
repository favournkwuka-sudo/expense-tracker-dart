const form = document.getElementById("expenseForm");

const message = document.getElementById("message");

document.getElementById("date").value =
new Date().toISOString().split("T")[0];

form.addEventListener("submit",(e)=>{

e.preventDefault();

message.innerHTML="Expense submitted successfully!";

form.reset();

document.getElementById("date").value =
new Date().toISOString().split("T")[0];

});