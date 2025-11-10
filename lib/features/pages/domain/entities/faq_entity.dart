class FaqEntity {

  FaqEntity({
    this.id,
    this.questionAr,
    this.questionEn,
    this.answerAr,
    this.answerEn,
    this.createdAt,
    this.updatedAt,
  });
  final int? id;
  final String? questionAr;
  final String? questionEn;
  final String? answerAr;
  final String? answerEn;
  final String? createdAt;
  final String? updatedAt;
}
