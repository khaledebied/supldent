part of 'bulk_import_page_imports.dart';

class BulkImportState {
  final String? fileName;
  final BulkImportResultEntity? result;

  const BulkImportState({this.fileName, this.result});

  BulkImportState copyWith({
    String? fileName,
    BulkImportResultEntity? result,
  }) {
    return BulkImportState(
      fileName: fileName ?? this.fileName,
      result: result ?? this.result,
    );
  }
}

class BulkImportPageController {
  final stateCubit = GenericBloc<BulkImportState>(const BulkImportState());
  late final BulkImportUseCase _bulkImport;
  dart_io.File? _selectedFile;

  BulkImportPageController() {
    _bulkImport = getIt<BulkImportUseCase>();
  }

  Future<void> pickFile(BuildContext context) async {
    final fileService = getIt<AppFileService>();
    final files = await fileService.pickFile(
      context,
      allowedExtensions: ['xlsx', 'csv'],
      allowMultiple: false,
    );
    if (files != null && files.isNotEmpty) {
      _selectedFile = files.first;
      stateCubit.onUpdateData(
        BulkImportState(fileName: _selectedFile!.path.split('/').last),
      );
    }
  }

  Future<void> downloadTemplate() async {
    try {
      final csv = _buildTemplateCsv();
      final dir = await getTemporaryDirectory();
      final file = dart_io.File('${dir.path}/supldent_products_template.csv');
      await file.writeAsString(csv);

      await Share.shareXFiles(
        [XFile(file.path, mimeType: 'text/csv')],
        subject: 'نموذج استيراد المنتجات - Supldent',
      );
    } catch (_) {
      AppSnackBar.showWarningSnackBar(
        message: 'تعذّر تحميل النموذج، حاول مرة أخرى',
      );
    }
  }

  String _buildTemplateCsv() {
    final headers = [
      'اسم المنتج',
      'الفئة',
      'الماركة',
      'الوصف',
      'السعر',
      'سعر قبل الخصم',
      'الكمية المتاحة',
      'SKU',
      'حد التنبيه',
      'الوزن (كيلو)',
      'الأبعاد (W×H×D)',
    ];

    final example1 = [
      'فرشاة أسنان كهربائية',
      'فرش الأسنان',
      'Oral-B',
      'فرشاة بتقنية الصوت',
      '350',
      '450',
      '20',
      'SKU-001',
      '5',
      '0.3',
      '15×8×5',
    ];

    final example2 = [
      'معجون تبييض طبي',
      'مستحضرات العناية',
      'Colgate',
      'معجون بالفلوريد',
      '85',
      '',
      '50',
      'SKU-002',
      '10',
      '0.1',
      '10×4×4',
    ];

    String toCsvRow(List<String> cells) =>
        cells.map((c) => '"$c"').join(',');

    return '${toCsvRow(headers)}\n${toCsvRow(example1)}\n${toCsvRow(example2)}\n';
  }

  Future<void> importNow(BuildContext context) async {
    if (_selectedFile == null) return;
    final state = stateCubit.state.data;

    final result = await _bulkImport(_selectedFile!);

    result.when(
      isSuccess: (importResult) {
        stateCubit.onUpdateData(
          BulkImportState(fileName: state.fileName, result: importResult),
        );
        if (importResult != null &&
            importResult.errorCount == 0 &&
            context.mounted) {
          Navigator.of(context).pop(true);
        }
      },
      isError: (_) {},
    );
  }

  void dispose() {
    stateCubit.close();
  }
}
