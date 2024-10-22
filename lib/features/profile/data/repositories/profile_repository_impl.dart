import 'package:flutter_tdd/core/models/model_to_domain/model_to_domain.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter_tdd/features/profile/domain/repositories/profile_repository.dart';

@Injectable(as: ProfileRepository)
class ProfileRepositoryImpl extends ProfileRepository with ModelToDomainResult {}