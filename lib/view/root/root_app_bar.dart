import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/crud_stack_bloc.dart';
import '../../bloc/event_state/crud_stack_es.dart';
import '../../bloc/event_state/turn_order_body_es.dart';
import '../../bloc/turn_order_body_bloc.dart';
import '../../database/cards_stack.dart';

class RootAppBar extends StatefulWidget {
  const RootAppBar({super.key});

  @override
  State<RootAppBar> createState() => _RootAppBarState();
}

class _RootAppBarState extends State<RootAppBar> {
  // /*late */ List<CardsStack> db = [];
  List<CardsStack> stacks = [];

  @override
  Widget build(BuildContext context) {
    //var size = MediaQuery.of(context).size;
    return BlocBuilder<CRUDStackBloc, CRUDStackState>(
        builder: (context, state) {
      if (state is CRUDStackSuccessActionState) {
        //stacks.clear();
        List<CardsStack> localStacks = [];
        var allStacks = state.stacks;
        if (allStacks.isNotEmpty) {
          for (var element in allStacks) {
            if (element.isActive) {
              localStacks.add(element);
            }
          }
        }
        stacks = localStacks;
      } else {
        //print("RootAppBar state is NOT CRUDStackSuccessActionState");
      }
      return Container(
        //width: size.width,
        color: Colors.yellow[50],
        child: Container(
          //width: size.width,
          margin: const EdgeInsets.fromLTRB(0, 30, 0, 0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: <Widget>[
                  GestureDetector(
                    child: Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.only(
                          topRight: Radius.circular(10),
                          bottomRight: Radius.circular(10),
                        ),
                        border: Border.all(
                          color: Colors.black,
                          width: 2,
                        ),
                      ),
                      child: Center(
                        child: const Icon(Icons.checklist_rtl, size: 40),
                      ),
                    ),
                    onTap: () {
                      //widget._scaffoldKey.currentState?.openDrawer();
                      if (mounted) {
                        Scaffold.of(context).openDrawer();
                        //  context.read<ProviderBloc>()
                        //              .add(DrawerEvent());
                      } else {
                        //print("RootAppBar widget is not mounted");
                      }
                    },
                  ),
                  Expanded(
                    child: Container(
                      //width: 300, // size.width - 80,
                      height: 100,
                      margin: const EdgeInsets.only(right: 5, bottom: 5),
                      //color: Colors.yellow,
                      child: ReorderableListView.builder(
                        scrollDirection: Axis.horizontal,
                        //itemCount: db.length,

                        itemCount: stacks.isEmpty ? 0 : stacks.length,
                        onReorderItem: (oldIndex, newIndex) {
                          // if (newIndex > oldIndex) {
                          //   newIndex -= 1;
                          // }
                          print(
                              "\n RootAppBar onReorderItem oldIndex == $oldIndex, newIndex == $newIndex \n");
                          final item = stacks.removeAt(oldIndex);
                          stacks.insert(newIndex, item);
                          // context.read<CRUDStackBloc>().add(
                          //     CRUDStackReorderEvent(
                          //         stacks[oldIndex].id, stacks[newIndex].id));
                        },
                        itemBuilder: (context, index) {
                          return GestureDetector(
                            key: Key(stacks[index].id.toString()),
                            child: Container(
                              width: 68,
                              height: 100,
                              margin: const EdgeInsets.only(left: 5),
                              decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Center(
                                child: Container(
                                  //margin: const EdgeInsets.only(left: 5),
                                  width: 64,
                                  height: 96,
                                  decoration: BoxDecoration(
                                    color: Colors
                                        .blue[100], // stacks[index].stackColor,
                                    borderRadius: BorderRadius.circular(10),
                                    border: BoxBorder.fromLTRB(
                                      bottom: BorderSide(
                                        color: stacks[index]
                                            .stackColor, // Colors.black,
                                        width: 7.5,
                                      ),
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      stacks[index].name,
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            onTap: () {
                              //print(
                              //  "\n RootAppBar stacks[index].stackType == ${stacks[index].stackType} \n");
                              context.read<TurnOrderBodyBloc>().add(
                                  TurnOrderBodyChangeActiveStackEvent(
                                      stacks[index].id));
                            },
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    });
  }
}
