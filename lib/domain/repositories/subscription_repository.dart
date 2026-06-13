import '../models/subscription_model.dart';
import '../models/invoice_model.dart';
import '../models/pricing_config.dart';

abstract class SubscriptionRepository {
  Future<SubscriptionModel?> getSubscription(String schoolId);
  Future<void> saveSubscription(SubscriptionModel subscription);
  Future<List<InvoiceModel>> getInvoices(String schoolId);
  Future<void> saveInvoice(String schoolId, InvoiceModel invoice);
  Future<PricingConfig> getPricingConfig();
  Future<void> updatePricingConfig(PricingConfig config);
  
  // Usage Statistics Queries
  Future<int> getActiveStudentsCount(String schoolId);
  Future<int> getActiveTeachersCount(String schoolId);
  Future<int> getActiveDriversCount(String schoolId);
  Future<int> getActiveGatekeepersCount(String schoolId);
  Future<int> getActiveParentsCount(String schoolId);

  // Real-time Streams
  Stream<SubscriptionModel?> streamSubscription(String schoolId);
  Stream<List<InvoiceModel>> streamInvoices(String schoolId);
}
