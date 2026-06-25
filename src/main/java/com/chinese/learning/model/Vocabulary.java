package com.chinese.learning.model;

import jakarta.persistence.*;
import java.io.Serializable;

@Entity
@Table(name = "Vocabularies")
public class Vocabulary implements Serializable {
    private static final long serialVersionUID = 1L;

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "vocabularyId")
    private int vocabularyId;

    @Column(name = "chineseWord", nullable = false)
    private String chineseWord;

    @Column(name = "pinyin", nullable = false)
    private String pinyin;

    @Column(name = "meaning", nullable = false)
    private String meaning;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "lessonId", nullable = false)
    private Lesson lesson;

    public Vocabulary() {
    }

    public Vocabulary(String chineseWord, String pinyin, String meaning, Lesson lesson) {
        this.chineseWord = chineseWord;
        this.pinyin = pinyin;
        this.meaning = meaning;
        this.lesson = lesson;
    }

    // Getters and Setters
    public int getVocabularyId() {
        return vocabularyId;
    }

    public void setVocabularyId(int vocabularyId) {
        this.vocabularyId = vocabularyId;
    }

    public String getChineseWord() {
        return chineseWord;
    }

    public void setChineseWord(String chineseWord) {
        this.chineseWord = chineseWord;
    }

    public String getPinyin() {
        return pinyin;
    }

    public void setPinyin(String pinyin) {
        this.pinyin = pinyin;
    }

    public String getMeaning() {
        return meaning;
    }

    public void setMeaning(String meaning) {
        this.meaning = meaning;
    }

    public Lesson getLesson() {
        return lesson;
    }

    public void setLesson(Lesson lesson) {
        this.lesson = lesson;
    }
}

