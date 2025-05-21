// nombre, email, celular

class Contact{
  String name;
  String email;
  String phone;
  Contact(this.name,this.email,this.phone);
  static toMap(Contact contact){
    return {
      "name":contact.name,
      "email":contact.email,
      "phone":contact.phone
    };
  }

  factory Contact.fromMap(Map<String, dynamic> map){
    return Contact(map["name"],map["email"],map["phone"]);
  }
}