import React, { useState } from 'react';
import { View, Text, TouchableOpacity, StyleSheet, SafeAreaView, Dimensions } from 'react-native';
import { StatusBar } from 'expo-status-bar';
import { LinearGradient } from 'expo-linear-gradient';
import { Trophy, CheckCircle2, XCircle, ArrowRight, RotateCcw, HelpCircle } from 'lucide-react-native';

const { width, height } = Dimensions.get('window');

const questions = [
  {
    id: 1,
    question: "What is the capital of France?",
    options: ["Paris", "London", "Berlin", "Madrid"],
    answer: "Paris",
  },
  {
    id: 2,
    question: "Which planet is known as the Red Planet?",
    options: ["Venus", "Mars", "Jupiter", "Saturn"],
    answer: "Mars",
  },
  {
    id: 3,
    question: "What is 15 + 28?",
    options: ["41", "43", "45", "33"],
    answer: "43",
  },
  {
    id: 4,
    question: "Who painted the Mona Lisa?",
    options: ["Van Gogh", "Picasso", "Da Vinci", "Michelangelo"],
    answer: "Da Vinci",
  },
  {
    id: 5,
    question: "Which of these is NOT a programming language?",
    options: ["Python", "Java", "Snake", "Ruby"],
    answer: "Snake",
  },
];

export default function App() {
  const [screen, setScreen] = useState('welcome');
  const [currentQuestionIndex, setCurrentQuestionIndex] = useState(0);
  const [score, setScore] = useState(0);
  const [selectedOption, setSelectedOption] = useState(null);
  const [isCorrect, setIsCorrect] = useState(null);

  const startQuiz = () => {
    setScreen('quiz');
    setScore(0);
    setCurrentQuestionIndex(0);
    setSelectedOption(null);
    setIsCorrect(null);
  };

  const handleAnswerSelection = (option) => {
    if (selectedOption !== null) return;

    setSelectedOption(option);
    const correct = option === questions[currentQuestionIndex].answer;
    setIsCorrect(correct);
    
    if (correct) {
      setScore(score + 1);
    }
  };

  const nextQuestion = () => {
    if (currentQuestionIndex + 1 < questions.length) {
      setCurrentQuestionIndex(currentQuestionIndex + 1);
      setSelectedOption(null);
      setIsCorrect(null);
    } else {
      setScreen('result');
    }
  };

  return (
    <View style={styles.container}>
      <StatusBar style="light" />
      <LinearGradient
        colors={['#0f172a', '#1e1b4b']}
        style={styles.background}
      />

      {screen === 'welcome' && (
        <SafeAreaView style={styles.screenContainer}>
          <View style={styles.card}>
            <View style={styles.iconContainer}>
              <HelpCircle size={80} color="#fcd34d" />
            </View>
            <Text style={styles.title}>Quiz Master</Text>
            <Text style={styles.subtitle}>Test your knowledge and challenge your brain!</Text>
            
            <TouchableOpacity 
              style={styles.primaryButton}
              onPress={startQuiz}
              activeOpacity={0.8}
            >
              <LinearGradient
                colors={['#6366f1', '#a855f7']}
                start={{ x: 0, y: 0 }}
                end={{ x: 1, y: 0 }}
                style={styles.gradientButton}
              >
                <Text style={styles.buttonText}>Start Quiz</Text>
                <ArrowRight color="#fff" size={20} />
              </LinearGradient>
            </TouchableOpacity>
          </View>
        </SafeAreaView>
      )}

      {screen === 'quiz' && (
        <SafeAreaView style={styles.screenContainer}>
          <View style={styles.header}>
            <Text style={styles.progressText}>
              Question {currentQuestionIndex + 1} of {questions.length}
            </Text>
            <View style={styles.progressBarBg}>
              <View 
                style={[
                  styles.progressBarFill, 
                  { width: `${((currentQuestionIndex + 1) / questions.length) * 100}%` }
                ]} 
              />
            </View>
          </View>

          <View style={styles.questionCard}>
            <Text style={styles.questionText}>{questions[currentQuestionIndex].question}</Text>
          </View>

          <View style={styles.optionsContainer}>
            {questions[currentQuestionIndex].options.map((option, index) => {
              const isSelected = selectedOption === option;
              const isAnswerCorrect = option === questions[currentQuestionIndex].answer;
              
              let optionStyle = styles.optionButton;
              let icon = null;

              if (selectedOption !== null) {
                if (isAnswerCorrect) {
                  optionStyle = [styles.optionButton, styles.optionCorrect];
                  icon = <CheckCircle2 size={20} color="#10b981" />;
                } else if (isSelected && !isAnswerCorrect) {
                  optionStyle = [styles.optionButton, styles.optionWrong];
                  icon = <XCircle size={20} color="#ef4444" />;
                }
              }

              return (
                <TouchableOpacity
                  key={index}
                  style={optionStyle}
                  onPress={() => handleAnswerSelection(option)}
                  disabled={selectedOption !== null}
                  activeOpacity={0.7}
                >
                  <Text style={[
                    styles.optionText,
                    selectedOption !== null && isAnswerCorrect && { color: '#10b981', fontWeight: '700' },
                    selectedOption !== null && isSelected && !isAnswerCorrect && { color: '#ef4444', fontWeight: '700' }
                  ]}>
                    {option}
                  </Text>
                  {icon}
                </TouchableOpacity>
              );
            })}
          </View>

          {selectedOption !== null && (
            <TouchableOpacity 
              style={styles.nextButton} 
              onPress={nextQuestion}
              activeOpacity={0.8}
            >
              <LinearGradient
                colors={['#10b981', '#059669']}
                style={styles.gradientButton}
              >
                <Text style={styles.buttonText}>
                  {currentQuestionIndex + 1 === questions.length ? "Finish Quiz" : "Next Question"}
                </Text>
                <ArrowRight color="#fff" size={20} />
              </LinearGradient>
            </TouchableOpacity>
          )}
        </SafeAreaView>
      )}

      {screen === 'result' && (
        <SafeAreaView style={styles.screenContainer}>
          <View style={styles.card}>
            <View style={[styles.iconContainer, { backgroundColor: 'rgba(252, 211, 77, 0.1)' }]}>
              <Trophy size={100} color="#fcd34d" />
            </View>
            <Text style={styles.title}>All Finished!</Text>
            <View style={styles.resultDetails}>
              <Text style={styles.resultLabel}>Your Score</Text>
              <Text style={styles.resultScore}>{score} / {questions.length}</Text>
              <Text style={styles.scorePercentage}>
                {Math.round((score / questions.length) * 100)}% Success
              </Text>
            </View>
            
            <TouchableOpacity 
              style={styles.primaryButton}
              onPress={startQuiz}
              activeOpacity={0.8}
            >
              <LinearGradient
                colors={['#6366f1', '#a855f7']}
                start={{ x: 0, y: 0 }}
                end={{ x: 1, y: 0 }}
                style={styles.gradientButton}
              >
                <RotateCcw color="#fff" size={20} />
                <Text style={[styles.buttonText, { marginLeft: 10 }]}>Try Again</Text>
              </LinearGradient>
            </TouchableOpacity>
          </View>
        </SafeAreaView>
      )}
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: '#0f172a',
  },
  background: {
    position: 'absolute',
    left: 0,
    right: 0,
    top: 0,
    height: height,
  },
  screenContainer: {
    flex: 1,
    padding: 24,
    justifyContent: 'center',
  },
  header: {
    marginTop: 20,
    marginBottom: 40,
  },
  progressText: {
    color: '#94a3b8',
    fontSize: 16,
    fontWeight: '600',
    marginBottom: 8,
  },
  progressBarBg: {
    height: 8,
    backgroundColor: 'rgba(255,255,255,0.1)',
    borderRadius: 4,
    overflow: 'hidden',
  },
  progressBarFill: {
    height: '100%',
    backgroundColor: '#6366f1',
    borderRadius: 4,
  },
  card: {
    backgroundColor: 'rgba(30, 41, 59, 0.5)',
    borderRadius: 32,
    padding: 40,
    alignItems: 'center',
    borderWidth: 1,
    borderColor: 'rgba(255,255,255,0.1)',
  },
  iconContainer: {
    width: 140,
    height: 140,
    borderRadius: 70,
    backgroundColor: 'rgba(99, 102, 241, 0.1)',
    justifyContent: 'center',
    alignItems: 'center',
    marginBottom: 24,
  },
  title: {
    color: '#fff',
    fontSize: 32,
    fontWeight: '800',
    marginBottom: 12,
    textAlign: 'center',
  },
  subtitle: {
    color: '#94a3b8',
    fontSize: 18,
    textAlign: 'center',
    lineHeight: 26,
    marginBottom: 40,
  },
  questionCard: {
    marginBottom: 40,
  },
  questionText: {
    color: '#fff',
    fontSize: 26,
    fontWeight: '700',
    lineHeight: 34,
  },
  optionsContainer: {
    gap: 16,
  },
  optionButton: {
    backgroundColor: 'rgba(255,255,255,0.05)',
    borderRadius: 16,
    padding: 20,
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    borderWidth: 1,
    borderColor: 'rgba(255,255,255,0.1)',
  },
  optionText: {
    color: '#e2e8f0',
    fontSize: 18,
    fontWeight: '500',
  },
  optionCorrect: {
    backgroundColor: 'rgba(16, 185, 129, 0.1)',
    borderColor: '#10b981',
  },
  optionWrong: {
    backgroundColor: 'rgba(239, 68, 68, 0.1)',
    borderColor: '#ef4444',
  },
  primaryButton: {
    width: '100%',
    height: 60,
    borderRadius: 16,
    overflow: 'hidden',
  },
  nextButton: {
    marginTop: 40,
    height: 60,
    borderRadius: 16,
    overflow: 'hidden',
  },
  gradientButton: {
    flex: 1,
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'center',
    gap: 10,
  },
  buttonText: {
    color: '#fff',
    fontSize: 18,
    fontWeight: '700',
  },
  resultDetails: {
    alignItems: 'center',
    marginBottom: 40,
  },
  resultLabel: {
    color: '#94a3b8',
    fontSize: 20,
    fontWeight: '600',
    marginBottom: 8,
  },
  resultScore: {
    color: '#fff',
    fontSize: 48,
    fontWeight: '800',
    marginBottom: 4,
  },
  scorePercentage: {
    color: '#10b981',
    fontSize: 18,
    fontWeight: '600',
  },
});
