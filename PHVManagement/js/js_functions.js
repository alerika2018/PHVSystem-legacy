
function PhoneFormat(ElementToFind)
{
    var MainContent_txtPhone = document.getElementById(ElementToFind);
    var keyCode = (window.Event) ? event.which : event.keyCode;
    if (keyCode === 8)
    {
        //8 backspace
        return;
    }
    //console.log(keyCode);
    //return;

    if ((keyCode >= 96 & keyCode <= 105) || (keyCode === 109) || (keyCode >= 48 & keyCode <= 57) || (keyCode >= 35 & keyCode <= 37) || (keyCode === 39) || (keyCode === 46)) {
        //se ingreso algun numero del 0-9 o backspace   
        //35 end
        //36 home
        //37 flecha derecha
        //39 flecha izquierda
        //109 guion
        //96-105 numeros teclado numerico
        //48-57 numeros barra superior
        //46 delete
    }
    else
    {
        //estas variables para saber en que posicion se puso un caracter no admitido
        var startPos = MainContent_txtPhone.selectionStart;
        var endPos = MainContent_txtPhone.selectionEnd;
        console.log(MainContent_txtPhone.value.substring(0, startPos - 1));
        //console.log(MainContent_txtPhone.value.substring(startPos, MainContent_txtPhone.value.length));
        MainContent_txtPhone.value = MainContent_txtPhone.value.substring(0, startPos - 1) + MainContent_txtPhone.value.substring(startPos, MainContent_txtPhone.value.length);        
    }

    if ((MainContent_txtPhone.value.length == 3) || (MainContent_txtPhone.value.length == 7))
    {
        MainContent_txtPhone.value = MainContent_txtPhone.value + "-";
    }
}


 