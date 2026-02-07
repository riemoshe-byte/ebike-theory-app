export interface UserAnswer {
  questionId: string;
  selectedAnswer: number;
  isCorrect: boolean;
}

export interface ExamResult {
  answers: UserAnswer[];
  score: number;
  passed: boolean;
}
