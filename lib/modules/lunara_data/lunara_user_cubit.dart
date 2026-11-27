import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LunaraUserState extends Equatable {
  final String name;
  final String birthDay;
  final String birthMonth;
  final String birthYear;
  final String birthTime;
  final bool unknownBirthTime;
  final String birthPlace;
  final String zodiacId;
  final List<String> interests;
  final String energyGender;
  final bool dailyReminder;
  final String reminderTime;
  final bool isPremium;
  final int freeChatRemaining;
  final bool autoDeletePalmPhoto;
  final bool onboardingDone;

  const LunaraUserState({
    this.name = 'Linh',
    this.birthDay = '08',
    this.birthMonth = '03',
    this.birthYear = '1999',
    this.birthTime = '21:15',
    this.unknownBirthTime = false,
    this.birthPlace = 'TP. Hồ Chí Minh',
    this.zodiacId = 'pisces',
    this.interests = const ['Tình yêu', 'Sự nghiệp'],
    this.energyGender = 'Nữ',
    this.dailyReminder = true,
    this.reminderTime = '08:00',
    this.isPremium = false,
    this.freeChatRemaining = 3,
    this.autoDeletePalmPhoto = true,
    this.onboardingDone = false,
  });

  String get formattedBirthDate => '$birthDay/$birthMonth/$birthYear';

  LunaraUserState copyWith({
    String? name,
    String? birthDay,
    String? birthMonth,
    String? birthYear,
    String? birthTime,
    bool? unknownBirthTime,
    String? birthPlace,
    String? zodiacId,
    List<String>? interests,
    String? energyGender,
    bool? dailyReminder,
    String? reminderTime,
    bool? isPremium,
    int? freeChatRemaining,
    bool? autoDeletePalmPhoto,
    bool? onboardingDone,
  }) {
    return LunaraUserState(
      name: name ?? this.name,
      birthDay: birthDay ?? this.birthDay,
      birthMonth: birthMonth ?? this.birthMonth,
      birthYear: birthYear ?? this.birthYear,
      birthTime: birthTime ?? this.birthTime,
      unknownBirthTime: unknownBirthTime ?? this.unknownBirthTime,
      birthPlace: birthPlace ?? this.birthPlace,
      zodiacId: zodiacId ?? this.zodiacId,
      interests: interests ?? this.interests,
      energyGender: energyGender ?? this.energyGender,
      dailyReminder: dailyReminder ?? this.dailyReminder,
      reminderTime: reminderTime ?? this.reminderTime,
      isPremium: isPremium ?? this.isPremium,
      freeChatRemaining: freeChatRemaining ?? this.freeChatRemaining,
      autoDeletePalmPhoto: autoDeletePalmPhoto ?? this.autoDeletePalmPhoto,
      onboardingDone: onboardingDone ?? this.onboardingDone,
    );
  }

  @override
  List<Object?> get props => [
        name,
        birthDay,
        birthMonth,
        birthYear,
        birthTime,
        unknownBirthTime,
        birthPlace,
        zodiacId,
        interests,
        energyGender,
        dailyReminder,
        reminderTime,
        isPremium,
        freeChatRemaining,
        autoDeletePalmPhoto,
        onboardingDone,
      ];
}

class LunaraUserCubit extends Cubit<LunaraUserState> {
  LunaraUserCubit() : super(const LunaraUserState());

  void updateBirthProfile({
    String? name,
    String? day,
    String? month,
    String? year,
    String? birthTime,
    bool? unknownBirthTime,
    String? birthPlace,
  }) {
    final nextDay = day ?? state.birthDay;
    final nextMonth = month ?? state.birthMonth;
    final d = int.tryParse(nextDay) ?? 8;
    final m = int.tryParse(nextMonth) ?? 3;
    emit(
      state.copyWith(
        name: name,
        birthDay: nextDay,
        birthMonth: nextMonth,
        birthYear: year,
        birthTime: birthTime,
        unknownBirthTime: unknownBirthTime,
        birthPlace: birthPlace,
        zodiacId: _computeZodiacId(d, m),
      ),
    );
  }

  void toggleInterest(String item) {
    final next = List<String>.from(state.interests);
    if (next.contains(item)) {
      if (next.length > 1) next.remove(item);
    } else {
      next.add(item);
    }
    emit(state.copyWith(interests: next));
  }

  void setEnergyGender(String gender) => emit(state.copyWith(energyGender: gender));

  void setDailyReminder(bool enabled) => emit(state.copyWith(dailyReminder: enabled));

  void setAutoDeletePalmPhoto(bool enabled) =>
      emit(state.copyWith(autoDeletePalmPhoto: enabled));

  void completeOnboarding() => emit(state.copyWith(onboardingDone: true));

  void activatePremium() => emit(state.copyWith(isPremium: true));

  void decrementFreeChat() {
    if (!state.isPremium && state.freeChatRemaining > 0) {
      emit(state.copyWith(freeChatRemaining: state.freeChatRemaining - 1));
    }
  }

  String _computeZodiacId(int d, int m) {
    if ((m == 3 && d >= 21) || (m == 4 && d <= 19)) return 'aries';
    if ((m == 4 && d >= 20) || (m == 5 && d <= 20)) return 'taurus';
    if ((m == 5 && d >= 21) || (m == 6 && d <= 20)) return 'gemini';
    if ((m == 6 && d >= 21) || (m == 7 && d <= 22)) return 'cancer';
    if ((m == 7 && d >= 23) || (m == 8 && d <= 22)) return 'leo';
    if ((m == 8 && d >= 23) || (m == 9 && d <= 22)) return 'virgo';
    if ((m == 9 && d >= 23) || (m == 10 && d <= 22)) return 'libra';
    if ((m == 10 && d >= 23) || (m == 11 && d <= 21)) return 'scorpio';
    if ((m == 11 && d >= 22) || (m == 12 && d <= 21)) return 'sagittarius';
    if ((m == 12 && d >= 22) || (m == 1 && d <= 19)) return 'capricorn';
    if ((m == 1 && d >= 20) || (m == 2 && d <= 18)) return 'aquarius';
    return 'pisces';
  }
}
