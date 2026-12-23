import 'package:praktikum_10_igo_pml/clean_architecture/data/data_sources/mahasiswa_local_data_source.dart';
import 'package:praktikum_10_igo_pml/clean_architecture/data/models/mahasiswa_model.dart';
import 'package:praktikum_10_igo_pml/clean_architecture/domain/entities/mahasiswa.dart';
import 'package:praktikum_10_igo_pml/clean_architecture/domain/repositories/mahasiswa_repository.dart';

class MahasiswaLocalRepositoryImpl implements MahasiswaRepository {
  final MahasiswaLocalDataSource localDataSource;

  MahasiswaLocalRepositoryImpl(this.localDataSource);

  @override
  Future<List<Mahasiswa>> getAllMahasiswa() async {
    return await localDataSource.getAllMahasiswa();
  }

  @override
  Future<List<Mahasiswa>> searchMahasiswa(String query) async {
    return await localDataSource.searchMahasiswa(query);
  }

  @override
  Future<void> addMahasiswa(Mahasiswa mahasiswa) async {
    await localDataSource.addMahasiswa(MahasiswaModel.fromEntity(mahasiswa));
  }

  @override
  Future<void> updateMahasiswa(String nim, Mahasiswa mahasiswa) async {
    await localDataSource.updateMahasiswa(
      nim,
      MahasiswaModel.fromEntity(mahasiswa),
    );
  }

  @override
  Future<void> deleteMahasiswa(String nim) async {
    await localDataSource.deleteMahasiswa(nim);
  }
}
