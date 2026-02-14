
(function(API){
  API.myText = function(txt, options, x, y) {
      options = options ||{};
      /* Use as opções de propriedade de alinhamento para especificar o alinhamento de texto desejado
       * Para x será ignorado se o alinhamento de texto desejado for 'centro'.
       * O uso de opções pode facilmente estender a função para aplicar textos diferentes
       * estilos e tamanhos.
      */
      if( options.align == "center"){
          // Obtenha o tamanho da fonte
          var fontSize = this.internal.getFontSize(30);

          // Obtenha a largura da página
          var pageWidth = this.internal.pageSize.width;

          /*Obtenha a largura real do texto
          Você multiplica a largura da unidade de sua string pelo tamanho da fonte e divide
          pelo fator de escala interno. A divisão é necessária
          para o caso em que você usa unidades diferentes de 'pt' no construtor
          de jsPDF.
          */
          
          txtWidth = this.getStringUnitWidth(txt)*fontSize/this.internal.scaleFactor;

          // Calculate text's x coordinate
          x = ( pageWidth - txtWidth ) / 2;
      }

      // Draw text at x,y
      this.text(txt,x,y);
  }
})(jsPDF.API);

function creatPdfFile() {
      // input imports var


  var nameP = document.getElementById("input-nameP").value;
  var treatment = document.getElementById("input-treatment").value;
  var disease = document.getElementById("input-disease").value;
  var timeCourse = document.getElementById("input-time-course").value;
  var time = document.getElementById("input-time").value;
  var companionType = document.getElementById("companion-type").value;
  var companionName = document.getElementById("input-companion-name").value;
  var city = document.getElementById("city").value;
  var date = document.getElementById("input-date").value;
  var docName = document.getElementById("input-doc-name").value;
  var docSpecialty = document.getElementById("doc-specialty").value;
  var serviceUnit = document.getElementById("service-unit").value;
  var street = document.getElementById("input-street").value;
  var number1 = document.getElementById("input-number1").value;
  var number2 = document.getElementById("input-number2").value;


    
  
    if (nameP==null || nameP=="", treatment==null || treatment=="", disease==null || disease=="", timeCourse==null || timeCourse=="", time==null || time=="", companionType==null || companionType=="", companionName==null || companionName=="", city==null || city=="", date==null || date=="", docName==null || docName=="", docSpecialty==null || docSpecialty=="", serviceUnit==null || serviceUnit=="", number1==null || number1=="", street==null || street=="") {
      alert("Não deixe nada em branco. Obrigado!")
      
    } else {
    var doc = new jsPDF('p','in','a4');
    //imagem de fundo
    var imgData="data:image/png;base64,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AMTEFwBi4gsAMfEFgJj4AkBMfAEgJr4AEBNfAIiJLwDExBcAYuILADHxBYCY+AJATHwBICa+ABATXwCIiS8AxMQXAGLiCwAx8QWAmPgCQEx8ASAmvgAQE18AiIkvAMTEFwBi4gsAMfEFgJj4AkBMfAEgJr4AEBNfAIiJLwDExBcAYuILADHxBYCY+AJATHwBICa+ABATXwCIiS8AxMQXAGLiCwAx8QWAmPgCQEx8ASAmvgAQE18AiIkvAMTEFwBi4gsAMfEFgJj4AkBMfAEgJr4AEBNfAIiJLwDExBcAYuILADHxBYCY+AJATHwBICa+ABATXwCIiS8AxMQXAGLiCwAx8QWAmPgCQEx8ASAmvgAQE18AiIkvAMTEFwBi4gsAMfEFgJj4AkBMfAEgJr4AEBNfAIiJLwDExBcAYuILADHxBYCY+AJATHwBICa+ABATXwCIiS8AxMQXAGLiCwAx8QWAmPgCQEx8ASAmvgAQE18AiIkvAMTEFwBi4gsAMfEFgJj4AkBMfAEgJr4AEBNfAIiJLwDExBcAYuILADHxBYCY+AJATHwBICa+ABATXwCIiS8AxMQXAGLiCwAx8QWAmPgCQEx8ASAmvgAQE18AiIkvAMTEFwBi4gsAMfEFgJj4AkBMfAEgJr4AEBNfAIiJLwDExBcAYuILADHxBYCY+AJATHwBICa+ABATXwCIiS8AxMQXAGLiCwAx8QWAmPgCQEx8ASAmvgAQE18AiIkvAMTEFwBi4gsAMfEFgJj4AkBMfAEgJr4AEBNfAIiJLwDExBcAYuILADHxBYCY+AJATHwBICa+ABATXwCIiS8AxMQXAGLiCwAx8QWAmPgCQEx8ASAmvgAQE18AiIkvAMTEFwBi4gsAMfEFgJj4AkBMfAEgJr4AEBNfAIiJLwDExBcAYuILADHxBYCY+AJATHwBICa+ABATXwCIiS8AxMQXAGLiCwAx8QWAmPgCQEx8ASAmvgAQE18AiIkvAMTEFwBi4gsAMfEFgJj4AkBMfAEgJr4AEBNfAIiJLwDExBcAYuILADHxBYCY+AJATHwBICa+ABATXwCIiS8AxMQXAGLiCwAx8QWAmPgCQEx8ASAmvgAQE18AiIkvAMTEFwBi4gsAMfEFgJj4AkBMfAEgJr4AEBNfAIiJLwDExBcAYuILADHxBYCY+AJATHwBICa+ABATXwCIiS8AxMQXAGLiCwAx8QWAmPgCQEx8ASAmvgAQE18AiIkvAMTEFwBi4gsAMfEFgJj4AkBMfAEgJr4AEBNfAIiJLwDExBcAYuILADHxBYCY+AJATHwBICa+ABATXwCIiS8AxMQXAGLiCwAx8QWAmPgCQEx8ASAmvgAQE18AiIkvAMTEFwBi4gsAMfEFgJj4AkBMfAEgJr4AEBNfAIiJLwDExBcAYuILADHxBYCY+AJATHwBICa+ABATXwCIiS8AxMQXAGLiCwAx8QWAmPgCQEx8ASAmvgAQE18AiIkvAMTEFwBi4gsAMfEFgJj4AkBMfAEgJr4AEBNfAIiJLwDExBcAYuILADHxBYCY+AJATHwBICa+ABATXwCIiS8AxMQXAGLiCwAx8QWAmPgCQEx8ASAmvgAQE18AiIkvAMTEFwBi4gsAMfEFgJj4AkBMfAEgJr4AEBNfAIiJLwDExBcAYuILADHxBYCY+AJATHwBICa+ABATXwCIiS8AxMQXAGLiCwAx8QWAmPgCQEx8ASAmvgAQE18AiIkvAMTEFwBi4gsAMfEFgJj4AkBMfAEgJr4AEBNfAIiJLwDExBcAYuILADHxBYCY+AJATHwBICa+ABATXwCIiS8AxMQXAGLiCwAx8QWAmPgCQEx8ASAmvgAQE18AiIkvAMTEFwBi4gsAMfEFgJj4AkBMfAEgJr4AEBNfAIiJLwDExBcAYuILADHxBYCY+AJATHwBICa+ABATXwCIiS8AxMQXAGLiCwAx8QWAmPgCQEx8ASAmvgAQE18AiIkvAMTEFwBi4gsAMfEFgJj4AkBMfAEgJr4AEBNfAIiJLwDExBcAYuILADHxBYCY+AJATHwBICa+ABATXwCIiS8AxMQXAGLiCwAx8QWAmPgCQEx8ASAmvgAQE18AiIkvAMTEFwBi4gsAMfEFgJj4AkBMfAEgJr4AEBNfAIiJLwDExBcAYuILADHxBYCY+AJATHwBICa+ABATXwCIiS8AxMQXAGLiCwAx8QWAmPgCQEx8ASAmvgAQE18AiIkvAMTEFwBi4gsAMfEFgJj4AkBMfAEgJr4AEBNfAIiJLwDExBcAYuILADHxBYCY+AJATHwBICa+ABATXwCIiS8AxMQXAGLiCwAx8QWAmPgCQEx8ASAmvgAQE18AiIkvAMTEFwBi4gsAMfEFgJj4AkBMfAEgJr4AEBNfAIiJLwDExBcAYuILADHxBYCY+AJATHwBICa+ABATXwCIiS8AxMQXAGLiCwAx8QWAmPgCQEx8ASAmvgAQE18AiIkvAMTEFwBi4gsAMfEFgJj4AkBMfAEgJr4AEBNfAIiJLwDExBcAYuILADHxBYCY+AJATHwBICa+ABATXwCIiS8AxMQXAGLiCwAx8QWAmPgCQEx8ASAmvgAQE18AiIkvAMTEFwBi4gsAMfEFgJj4AkBMfAEgJr4AEBNfAIiJLwDExBcAYuILADHxBYCY+AJATHwBICa+ABATXwCIiS8AxMQXAGLiCwAx8QWAmPgCQEx8ASAmvgAQE18AiIkvAMTEFwBi4gsAMfEFgJj4AkBMfAEgJr4AEBNfAIiJLwDExBcAYuILADHxBYCY+AJATHwBICa+ABATXwCIiS8AxMQXAGLiCwAx8QWAmPgCQEx8ASAmvgAQE18AiIkvAMTEFwBi4gsAMfEFgJj4AkBMfAEgJr4AEBNfAIiJLwDExBcAYuILADHxBYCY+AJATHwBICa+ABATXwCIiS8AxMQXAGLiCwAx8QWAmPgCQEx8ASAmvgAQE18AiIkvAMTEFwBi4gsAMfEFgJj4AkBMfAEgJr4AEBNfAIiJLwDExBcAYuILADHxBYCY+AJATHwBICa+ABATXwCIiS8AxMQXAGLiCwAx8QWAmPgCQEx8ASAmvgAQE18AiIkvAMTEFwBi4gsAMfEFgJj4AkBMfAEgJr4AEBNfAIiJLwDExBcAYuILADHxBYCY+AJATHwBICa+ABATXwCIiS8AxMQXAGLiCwAx8QWAmPgCQEx8ASAmvgAQE18AiIkvAMTEFwBi4gsAMfEFgJj4AkBMfAEgJr4AEBNfAIiJLwDExBcAYuILADHxBYCY+AJATHwBICa+ABATXwCIiS8AxMQXAGLiCwAx8QWAmPgCQEx8ASAmvgAQE18AiIkvAMTEFwBi4gsAMfEFgJj4AkBMfAEgJr4AEBNfAIiJLwDExBcAYuILADHxBYCY+AJATHwBICa+ABATXwCIiS8AxMQXAGLiCwAx8QWAmPgCQEx8ASAmvgAQE18AiIkvAMTEFwBi4gsAMfEFgJj4AkBMfAEgJr4AEBNfAIiJLwDExBcAYuILADHxBYCY+AJATHwBICa+ABATXwCIiS8AxMQXAGLiCwAx8QWAmPgCQEx8ASAmvgAQE18AiIkvAMTEFwBi4gsAMfEFgJj4AkBMfAEgJr4AEBNfAIiJLwDExBcAYuILADHxBYCY+AJATHwBICa+ABATXwCIiS8AxMQXAGLiCwAx8QWAmPgCQEx8ASAmvgAQE18AiIkvAMTEFwBi4gsAMfEFgJj4AkBMfAEgJr4AEBNfAIiJLwDExBcAYuILADHxBYCY+AJATHwBICa+ABATXwCIiS8AxMQXAGLiCwAx8QWAmPgCQEx8ASAmvgAQE18AiIkvAMTEFwBi4gsAMfEFgJj4AkBMfAEgJr4AEBNfAIiJLwDExBcAYuILADHxBYCY+AJATHwBICa+ABATXwCIiS8AxMQXAGLiCwAx8QWAmPgCQEx8ASAmvgAQE18AiIkvAMTEFwBi4gsAMfEFgJj4AkBMfAEgJr4AEBNfAIiJLwDExBcAYuILADHxBYCY+AJATHwBICa+ABATXwCIiS8AxMQXAGLiCwAx8QWAmPgCQEx8ASAmvgAQE18AiIkvAMTEFwBi4gsAMfEFgJj4AkBMfAEgJr4AEBNfAIiJLwDExBcAYuILADHxBYCY+AJATHwBICa+ABATXwCIiS8AxMQXAGLiCwAx8QWAmPgCQEx8ASAmvgAQE18AiIkvAMTEFwBi4gsAMfEFgJj4AkBMfAEgJr4AEBNfAIiJLwDExBcAYuILADHxBYCY+AJATHwBICa+ABATXwCIiS8AxMQXAGLiCwAx8QWAmPgCQEx8ASAmvgAQE18AiIkvAMTEFwBi4gsAMfEFgJj4AkBMfAEgJr4AEBNfAIiJLwDExBcAYuILADHxBYCY+AJATHwBICa+ABATXwCIiS8AxMQXAGLiCwAx8QWAmPgCQEx8ASAmvgAQE18AiIkvAMTEFwBi4gsAMfEFgJj4AkBMfAEgJr4AEBNfAIiJLwDExBcAYuILADHxBYCY+AJATHwBICa+ABATXwCIiS8AxMQXAGLiCwAx8QWAmPgCQEx8ASAmvgAQE18AiIkvAMTEFwBi4gsAMfEFgJj4AkBMfAEgJr4AEBNfAIiJLwDExBcAYuILADHxBYCY+AJATHwBICa+ABATXwCIiS8AxMQXAGLiCwAx8QWAmPgCQEx8ASAmvgAQE18AiIkvAMTEFwBi4gsAMfEFgJj4AkBMfAEgJr4AEBNfAIiJLwDExBcAYuILADHxBYCY+AJATHwBICa+ABATXwCIiS8AxMQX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";
    
    doc.setFont("arial")
    doc.setFontStyle("normal")
    doc.setFontSize(12)
    doc.addImage(imgData, 'JPEG', 0, 0 ,8.3,11.7)
    doc.myText("ATESTADO MEDICO",{align: "center"},0,3);
    doc.myText("Atesto para os devidos fins, que o Sr.(a) " + nameP +", foi submetido a",{align: "center"},0,3.4);
    doc.myText(treatment + " em decorrência de " + disease + " necessitando de acompanhamento",{align: "center"},0,3.6);
    doc.myText("por um período de " + timeCourse + ",  a partir de " + time +".  Durante",{align: "center"},0,3.8);
    doc.myText("o período será acompanhado por seu (sua) " + companionType + ",  Sr (a). ",{align: "center"},0,4);
    doc.myText(companionName + ", que deverá ausentar-se do trabalho,",{align: "center"},0,4.2);
    doc.myText("pois sua assistência pessoal é indispensável, não podendo",{align: "center"},0,4.4);
    doc.myText("ser prestada simultaneamente com o exercício do cargo que ocupa atualmente.",{align: "center"},0,4.6);
    doc.myText(city + ", " + date,{align: "center"},0,6);
    doc.myText("______________________________",{align: "right"},1,6.3);
    doc.myText("Autorização do Paciente",{align: "right"},1.3,6.5);
    doc.myText("______________________________",{align: "left"},5,6.3);
    doc.myText("Assinatura ",{align: "right"},6,6.5);
    doc.myText(docName.toUpperCase(),{align: "left"},5,1.4);
    doc.myText(docSpecialty,{align: "left"},5,1.6);
    doc.myText(number1+"/"+number2,{align: "left"},5,10);
    doc.myText(serviceUnit,{align: "left"},5,10.2);
    doc.myText(street,{align: "left"},5,10.4);
  
    // Salvar em PDF
      doc.save(nameP+","+date+"."+docName+".pdf");
      alert("Dr(a). "+docName+" O Documento foi criado e salvo com Sucesso. Obrigado! ");
      
    }
  }