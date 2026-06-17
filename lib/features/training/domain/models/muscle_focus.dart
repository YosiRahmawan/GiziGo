enum MuscleFocus {
  fullBody,
  dada,
  punggung,
  kaki,
  perut,
  bahu,
  lengan,
  cardio,
  mobility;

  String get displayName {
    switch (this) {
      case MuscleFocus.fullBody:
        return 'Full Body';
      case MuscleFocus.dada:
        return 'Dada';
      case MuscleFocus.punggung:
        return 'Punggung';
      case MuscleFocus.kaki:
        return 'Kaki';
      case MuscleFocus.perut:
        return 'Perut';
      case MuscleFocus.bahu:
        return 'Bahu';
      case MuscleFocus.lengan:
        return 'Lengan';
      case MuscleFocus.cardio:
        return 'Cardio';
      case MuscleFocus.mobility:
        return 'Mobility';
    }
  }
}
