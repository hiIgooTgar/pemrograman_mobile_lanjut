import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:praktikum_10_igo_pml/clean_architecture/data/data_sources/mahasiswa_local_data_source.dart';
import 'package:praktikum_10_igo_pml/clean_architecture/data/data_sources/mahasiswa_remote_data_source.dart';
import 'package:praktikum_10_igo_pml/clean_architecture/data/repositories/mahasiswa_repository_impl.dart';
import 'package:praktikum_10_igo_pml/clean_architecture/domain/usecases/add_mahasiswa.dart';
import 'package:praktikum_10_igo_pml/clean_architecture/domain/usecases/delete_mahasiswa.dart';
import 'package:praktikum_10_igo_pml/clean_architecture/domain/usecases/get_all_mahasiswa.dart';
import 'package:praktikum_10_igo_pml/clean_architecture/domain/usecases/search_mahasiswa.dart';
import 'package:praktikum_10_igo_pml/clean_architecture/domain/usecases/update_mahasiswa.dart';
import 'package:praktikum_10_igo_pml/clean_architecture/presentation/bloc/mahasiswa_bloc.dart';
import 'package:praktikum_10_igo_pml/clean_architecture/presentation/bloc/mahasiswa_event.dart';
import 'package:praktikum_10_igo_pml/clean_architecture/presentation/pages/mahasiswa_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  final bool useLocalDb = true; // true = SQLite, false = API (MySQL)

  @override
  Widget build(BuildContext context) {
    final repo = MahasiswaRepositoryImpl(
      dataSource: useLocalDb
          ? MahasiswaLocalDataSourceImpl()
          : MahasiswaRemoteDataSourceImpl(),
    );

    return MaterialApp(
      title: 'Clean Architecture + BLOC',
      debugShowCheckedModeBanner: false,
      home: BlocProvider(
        create: (_) => MahasiswaBloc(
          getAllMahasiswa: GetAllMahasiswa(repo),
          searchMahasiswa: SearchMahasiswa(repo),
          addMahasiswa: AddMahasiswa(repo),
          updateMahasiswa: UpdateMahasiswa(repo),
          deleteMahasiswa: DeleteMahasiswa(repo),
        )..add(LoadMahasiswaEvent()),
        child: const MahasiswaPage(),
      ),
    );
  }
}
