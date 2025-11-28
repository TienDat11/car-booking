import 'package:carbooking/domain/entities/contact/contact_entity.dart';
import 'package:carbooking/domain/entities/payment-info/payment_info_entity.dart';
import 'package:carbooking/domain/repositories/contact_zalo_repository.dart';
import 'package:carbooking/domain/repositories/payment_info_repository.dart';

class ContactZaloUsecase {
  final ContactZaloRepository contactZaloRepository;

  ContactZaloUsecase(this.contactZaloRepository);

  Future<ContactEntity> call() {
    return contactZaloRepository.contactZalo();
  }
}
