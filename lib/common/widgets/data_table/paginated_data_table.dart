import 'package:data_table_2/data_table_2.dart';
import 'package:ecommerce_admin_panel/common/widgets/loaders/animation_loader.dart';
import 'package:ecommerce_admin_panel/utils/constants/image_strings.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';


class danPaginatedDataTable extends StatelessWidget {
  const danPaginatedDataTable({
    super.key,
    required this.columns,
    required this.source,
    this.rowsPerPage = 10,
    this.tableHeight = 760,
    this.onPageChanged,
    this.sortColumnIndex,
    this.dataRowHeight = danSizes.xl * 2,
    this.sortAscending = true,
    this.minWidth = 100,
  });


  final bool sortAscending;


  final int? sortColumnIndex;


  final int rowsPerPage;


  final List<DataColumn> columns;


  final Function(int)? onPageChanged;


  final double dataRowHeight;


  final double tableHeight;


  final double? minWidth;


  final DataTableSource source;


  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: tableHeight,
      child: PaginatedDataTable2(
        source: source,

        // Columns & Rows
        columns: columns,
        columnSpacing: 12,
        minWidth: minWidth,
        dividerThickness: 0,
        horizontalMargin: 12,
        rowsPerPage: rowsPerPage,
        dataRowHeight: dataRowHeight,


        // Checkbox
        showCheckboxColumn: true,


        // Pagination
        showFirstLastButtons: true,
        onPageChanged: onPageChanged,
        renderEmptyRowsInTheEnd: false,
        onRowsPerPageChanged: (noOfRows) {},


        // Header Design
        headingTextStyle: Theme.of(context).textTheme.titleMedium,
        headingRowColor: WidgetStateProperty.resolveWith((states) => danColors.primaryBackground),
        empty: danAnimationLoaderWidget(text: 'Nothing Found', animation: danImage.loadingAnimation,),
        headingRowDecoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(danSizes.borderRadiusMd),
            topRight: Radius.circular(danSizes.borderRadiusMd),
          )
        ),


        // Sorting
        sortColumnIndex: sortColumnIndex,
        sortAscending: sortAscending,
        sortArrowBuilder: (bool ascending, bool sorted) {
          if (sorted) {
            return Icon(ascending ? Iconsax.arrow_up_3 : Iconsax.arrow_down, size: danSizes.iconsm,);
          } else {
            return Icon(Iconsax.arrow_3, size: danSizes.iconsm,);
          }
        },
      ),
    );
  }
}
