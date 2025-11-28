import 'package:carbooking/domain/entities/contact/contact_entity.dart';

abstract class ContactZaloRepository {
  Future<ContactEntity> contactZalo();
}
