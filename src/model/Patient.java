package model;

public class Patient {
		private int id;
		private String name,desease,treatment,timeCourse,time,companionType,companionName,city,date,docName,number1,number2,docSpecialty,serviceUnit,street;
		
		public int getId() {
			return id;
		}
		public void setId(int id) {
			this.id = id;
		}
		public String getName() {
			return name;
		}
		public void setName(String name) {
			this.name = name;
		}
		public String getDesease() {
			return desease;
		}
		public void setDesease(String desease) {
			this.desease = desease;
		}
		public String getTreatment() {
			return treatment;
		}
		public void setTreatment(String treatment) {
			this.treatment = treatment;
		}
		public String getTimeCourse() {
			return timeCourse;
		}
		public void setTimeCourse(String timeCourse) {
			this.timeCourse = timeCourse;
		}
		public String getTime() {
			return time;
		}
		public void setTime(String time) {
			this.time = time;
		}
		public String getCompanionType() {
			return companionType;
		}
		public void setCompanionType(String companionType) {
			this.companionType = companionType;
		}
		public String getCompanionName() {
			return companionName;
		}
		public void setCompanionName(String companionName) {
			this.companionName = companionName;
		}
		public String getCity() {
			return city;
		}
		public void setCity(String city) {
			this.city = city;
		}
		public String getDate() {
			return date;
		}
		public void setDate(String date) {
			this.date = date;
		}
		public String getDocName() {
			return docName;
		}
		public void setDocName(String docName) {
			this.docName = docName;
		}
		public String getNumber1() {
			return number1;
		}
		public void setNumber1(String number1) {
			this.number1 = number1;
		}
		public String getNumber2() {
			return number2;
		}
		public void setNumber2(String number2) {
			this.number2 = number2;
		}
		public String getDocSpecialty() {
			return docSpecialty;
		}
		public void setDocSpecialty(String docSpecialty) {
			this.docSpecialty = docSpecialty;
		}
		public String getServiceUnit() {
			return serviceUnit;
		}
		public void setServiceUnit(String serviceUnit) {
			this.serviceUnit = serviceUnit;
		}
		public String getStreet() {
			return street;
		}
		public void setStreet(String street) {
			this.street = street;
		}
		@Override
		public String toString() {
			return "Patient [id=" + id + ", name=" + name + ", desease=" + desease + ", treatment=" + treatment
					+ ", timeCourse=" + timeCourse + ", time=" + time + ", companionType=" + companionType
					+ ", companionName=" + companionName + ", city=" + city + ", date=" + date + ", docName=" + docName
					+ ", number1=" + number1 + ", number2=" + number2 + ", docSpecialty=" + docSpecialty
					+ ", serviceUnit=" + serviceUnit + ", street=" + street + "]";
		}
		
		
}
