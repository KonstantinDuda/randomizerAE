import 'package:equatable/equatable.dart';

import '../../database/cards_stack.dart';

// Events
// Cards
class CRUDStackEvent extends Equatable {
  const CRUDStackEvent();

  @override
  List<Object> get props => [];
}

class CRUDStackInitialEvent extends CRUDStackEvent {}

class CRUDDataFromDBEvent extends CRUDStackEvent {}

class CRUDStackNewCardEvent extends CRUDStackEvent {
  final AECard card;
  const CRUDStackNewCardEvent(this.card);

  @override
  List<Object> get props => [card];
}

class CRUDStackUpdateAvailableListEvent extends CRUDStackEvent {
  final List<int> id;
  const CRUDStackUpdateAvailableListEvent(this.id);

  @override
  List<Object> get props => [id];
}

class CRUDStackDeleteCardEvent extends CRUDStackEvent {
  final int id;
  const CRUDStackDeleteCardEvent(this.id);

  @override
  List<Object> get props => [id];
}

class CRUDStackFilterEvent extends CRUDStackEvent {
  final String filterType;
  final String filterString;
  const CRUDStackFilterEvent(this.filterType, this.filterString);

  @override
  List<Object> get props => [filterType, filterString];
}

// Stacks
class CRUDStackNewStackEvent extends CRUDStackEvent {
  final CardsStack stack;
  const CRUDStackNewStackEvent(this.stack);

  @override
  List<Object> get props => [stack];
}

class CRUDStackUpdateStackEvent extends CRUDStackEvent {
  final CardsStack stack;
  const CRUDStackUpdateStackEvent(this.stack);

  @override
  List<Object> get props => [stack];
}

class CRUDStackDeleteStackEvent extends CRUDStackEvent {
  final int id;
  const CRUDStackDeleteStackEvent(this.id);

  @override
  List<Object> get props => [id];
}

// States
class CRUDStackState extends Equatable {
  const CRUDStackState();

  @override
  List<Object> get props => [];
}

class CRUDStackSuccessActionState extends CRUDStackState {
  final List<AECard> cards;
  final List<CardsStack> stacks;
  final String filterType;
  final String filterString;

  const CRUDStackSuccessActionState(
      [this.cards = const [],
      this.stacks = const [],
      this.filterType = "All",
      this.filterString = ""]);

  @override
  List<Object> get props => [cards, stacks, filterType, filterString];
}

class CRUDStackReorderEvent extends CRUDStackEvent {
  final int oldStackId;
  final int newStackId;

  const CRUDStackReorderEvent(this.oldStackId, this.newStackId);

  @override
  List<Object> get props => [oldStackId, newStackId];
}

class CRUDStackErrorActionState extends CRUDStackState {
  const CRUDStackErrorActionState();
}
