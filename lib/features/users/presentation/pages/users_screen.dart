import 'package:flutter/material.dart';
import 'package:flutter_app/core/di/injection_container.dart';
import 'package:flutter_app/core/res/configuration/text_field/text_field.dart';
import 'package:flutter_app/core/res/router/cubit_router.dart';
import 'package:flutter_app/core/routes/app_routes.dart';
import 'package:flutter_app/features/users/presentation/cubit/users/users_cubit.dart';
import 'package:flutter_app/features/users/presentation/cubit/users/users_state.dart';
import 'package:flutter_app/features/users/presentation/pages/users_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class UsersScreen extends StatelessWidget {
  const UsersScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
   return BlocProvider(
  create: (context) => getIt<UsersCubit>()..getUsersList(),
  child: Builder(
    builder: (context) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Users Screen'),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
          child: Column(
            children: [
              CustomTextField.searchField(
                controller: context.read<UsersCubit>().searchController,
                OnTap: () {
                },
                (val) {
                  context.read<UsersCubit>().searchUsers(val);
                },
              ),

              const SizedBox(height: 16),

              Expanded(
                child: BlocBuilder<UsersCubit, UsersState>(
                  builder: (context, state) {
                    if (state is UsersLoading) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    } else if (state is UsersLoaded) {
                      if (state.users.isEmpty) {
                        return const Center(
                          child: Text('No users found.'),
                        );
                      }

                      return GridView.builder(
                        itemCount: state.users.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 3,
                        ),
                        itemBuilder: (context, index) {
                          final user = state.users[index];
                          return InkWell(
                            onTap: () {
                              CustomNavigator.push(context, AppRoutes.detailsUser,
                                  arguments: user);

                            },
                            child: Card(
                              color: const Color.fromARGB(
                                  255, 235, 218, 255),
                              child: Center(
                                child: Text(
                                  '${user.name?.firstname ?? ''} ${user.name?.lastname ?? ''}',
                                  textAlign: TextAlign.center,
                                  style:  TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                    // background: Paint()..color = Color.fromARGB(255, 235, 218, 255),

                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    } else if (state is UsersError) {
                      return Center(
                        child: Text(state.failure.message),
                      );
                    }
                    return const SizedBox();
                  },
                ),
              ),
            ],
          ),
        ),
      );
    },
  ),
);
  }
}



// class UsersScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (context) => getIt<UsersCubit>()..getUsersList(),

//       child: Scaffold(
//         appBar: AppBar(
//           title: Text('Users Screen'),
//         ),
//         body: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 16.0),
//           child: BlocBuilder<UsersCubit , UsersState>(
//             builder: (context, state) {
//               if (state is UsersLoading) {
//                 return const Center(child: CircularProgressIndicator());
//               } else if (state is UsersLoaded) {
//                 if (state.users.isEmpty) {
//                   return const Center(child: Text('No users found.'));
//                 }

//                 return 
                
                
//                 GridView.builder(
//                   itemCount: state.users.length,
//                   gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                     crossAxisCount: 2,
//                     childAspectRatio: 3,
//                   ),
//                   itemBuilder: (context, index) {
//                     final user = state.users[index];
//                     return InkWell(
//                       onTap: () {
//                        CustomNavigator.push(context, UsersDetails(user: user));
//                       },
//                       child: Card(
//                         color: const Color.fromARGB(255, 235, 218, 255),
//                         child: Center(
//                           child: Text('${user.name?.firstname ?? ''} ${user.name?.lastname ?? ''}' , textAlign: TextAlign.center,
//                           style: const TextStyle(
//                             fontWeight: FontWeight.bold,
//                             fontSize: 16,
//                           ),
//                            ),
//                         )
//                       ),
//                     );
//                   },
//                 );
//               } else if (state is UsersError) {
//                 return Center(child: Text(state.failure.message));
//               } else {
//                 return Container();
//               }
//             }
           
//           ),
//         )
//       ),
//     );
//   }
// }








