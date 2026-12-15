import 'package:frontend/core/presentation/widget_support.dart';
import 'package:frontend/features/tours/presentation/bloc/tours_bloc/tours_bloc.dart';

// Menu values are backend field names; selecting one reloads tours in that order.
class SortBy {
  static Widget sortBy(BuildContext context) {
    return PopupMenuButton<String>(
      onSelected: (sort) {
        context.read<ToursBloc>().add(ToursEvent.getAllTours(sort: sort));
      },
      itemBuilder: (BuildContext context) {
        return const [
          PopupMenuItem(value: 'name', child: Text('Name')),
          PopupMenuItem(value: 'price', child: Text('Price')),
          PopupMenuItem(value: 'difficulty', child: Text('Difficulty')),
        ];
      },
    );
  }
}
