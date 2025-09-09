# Wordle Game 🎯 | Wordle Oyunu 🎯

*[English](#english) | [Türkçe](#türkçe)*

---

## English

A terminal-based English Wordle clone written in Ruby.

### Features

- 🎮 **Terminal-based interface** - Clean, colorful command-line experience
- 🇺🇸 **545 English words** - Comprehensive word database
- 🌈 **Visual feedback** - Color-coded hints for each guess
- 🎯 **Classic Wordle rules** - 6 attempts to guess a 5-letter word
- 🔄 **Replay functionality** - Play multiple games in one session
- ✅ **Input validation** - Real-time word verification
- 🎨 **Beautiful UI** - Emojis and colors enhance the experience

### Installation

1. **Prerequisites**: Ruby 2.7+ installed on your system

2. **Clone and setup**:
```bash
git clone <repository-url>
cd wordleruby
bundle install
```

3. **Make executable** (optional):
```bash
chmod +x wordle.rb
```

### Usage

Start the game:
```bash
ruby wordle.rb
# or if made executable:
./wordle.rb
```

### Game Rules

🎯 **Objective**: Guess the secret 5-letter English word

📝 **How to play**:
- You have **6 attempts** to guess the word
- Enter a valid 5-letter English word for each guess
- After each guess, letters are color-coded:
  - 🟩 **Green**: Correct letter in correct position
  - 🟨 **Yellow**: Correct letter in wrong position  
  - ⬜ **Gray**: Letter not in the word

🏆 **Winning**: Guess the word within 6 attempts!

### Screenshots

```
==================================================
                🎯 WORDLE GAME                
==================================================

📋 GAME RULES:
• Guess a 5-letter English word
• You have 6 attempts
• 🟩 Green: Correct letter, correct position
• 🟨 Yellow: Correct letter, wrong position
• ⬜ Gray: Letter not in word

📊 GUESS BOARD:
------------------------------
1. ADORE: A D O R E 
2. WORDY: W O R D Y 
3. WORLD: W O R L D 

🎉 CONGRATULATIONS! YOU WON! 🎉
```

### Technical Details

- **Language**: Ruby 2.7+
- **Dependencies**: `colorize` gem for terminal colors
- **Word count**: 545 carefully selected English words
- **Encoding**: UTF-8
- **Platform**: Cross-platform (macOS, Linux, Windows)

### File Structure

```
wordleruby/
├── wordle.rb      # Main game engine
├── word_list.rb   # Word database and validation
├── Gemfile        # Ruby gem dependencies
├── Gemfile.lock   # Locked gem versions
└── README.md      # This documentation
```

### Development

**Adding new words**: Edit the `load_words` method in `word_list.rb`

**Code structure**:
- `WordleGame` class handles game logic and UI
- `WordList` class manages word database and validation
- Modular design for easy extension

### Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

### License

MIT License - feel free to use and modify!

---

## Türkçe

Ruby ile yazılmış terminal tabanlı İngilizce Wordle klonu.

### Özellikler

- 🎮 **Terminal tabanlı arayüz** - Temiz, renkli komut satırı deneyimi
- 🇺🇸 **545 İngilizce kelime** - Kapsamlı kelime veritabanı
- 🌈 **Görsel geri bildirim** - Her tahmin için renkli ipuçları
- 🎯 **Klasik Wordle kuralları** - 5 harfli kelimeyi 6 denemede tahmin et
- 🔄 **Tekrar oynama** - Tek oturumda birden fazla oyun
- ✅ **Giriş doğrulama** - Gerçek zamanlı kelime doğrulama
- 🎨 **Güzel arayüz** - Emoji ve renkler deneyimi zenginleştiriyor

### Kurulum

1. **Gereksinimler**: Sisteminizde Ruby 2.7+ kurulu olmalı

2. **İndirme ve kurulum**:
```bash
git clone <repository-url>
cd wordleruby
bundle install
```

3. **Çalıştırılabilir yapma** (opsiyonel):
```bash
chmod +x wordle.rb
```

### Kullanım

Oyunu başlatın:
```bash
ruby wordle.rb
# veya çalıştırılabilir yapıldıysa:
./wordle.rb
```

### Oyun Kuralları

🎯 **Amaç**: Gizli 5 harfli İngilizce kelimeyi tahmin edin

📝 **Nasıl oynanır**:
- Kelimeyi tahmin etmek için **6 deneme** hakkınız var
- Her tahmin için geçerli 5 harfli İngilizce kelime girin
- Her tahminden sonra harfler renklendirilir:
  - 🟩 **Yeşil**: Doğru harf, doğru pozisyon
  - 🟨 **Sarı**: Doğru harf, yanlış pozisyon  
  - ⬜ **Gri**: Harf kelimede yok

🏆 **Kazanma**: Kelimeyi 6 deneme içinde tahmin edin!

### Ekran Görüntüleri

```
==================================================
                🎯 WORDLE GAME                
==================================================

📋 GAME RULES:
• Guess a 5-letter English word
• You have 6 attempts
• 🟩 Green: Correct letter, correct position
• 🟨 Yellow: Correct letter, wrong position
• ⬜ Gray: Letter not in word

📊 GUESS BOARD:
------------------------------
1. ADORE: A D O R E 
2. WORDY: W O R D Y 
3. WORLD: W O R L D 

🎉 CONGRATULATIONS! YOU WON! 🎉
```

### Teknik Detaylar

- **Dil**: Ruby 2.7+
- **Bağımlılıklar**: Terminal renkleri için `colorize` gem'i
- **Kelime sayısı**: Özenle seçilmiş 545 İngilizce kelime
- **Kodlama**: UTF-8
- **Platform**: Çapraz platform (macOS, Linux, Windows)

### Dosya Yapısı

```
wordleruby/
├── wordle.rb      # Ana oyun motoru
├── word_list.rb   # Kelime veritabanı ve doğrulama
├── Gemfile        # Ruby gem bağımlılıkları
├── Gemfile.lock   # Kilitli gem sürümleri
└── README.md      # Bu dokümantasyon
```

### Geliştirme

**Yeni kelime ekleme**: `word_list.rb` dosyasındaki `load_words` metodunu düzenleyin

**Kod yapısı**:
- `WordleGame` sınıfı oyun mantığı ve arayüzü yönetir
- `WordList` sınıfı kelime veritabanı ve doğrulama işlemlerini yapar
- Kolay genişletme için modüler tasarım

### Katkıda Bulunma

1. Repository'yi fork edin
2. Özellik dalı oluşturun
3. Değişikliklerinizi yapın
4. Kapsamlı test edin
5. Pull request gönderin

### Lisans

MIT Lisansı - kullanmakta ve değiştirmekte özgürsünüz!

---

## Development Notes | Geliştirme Notları

### Word List Expansion | Kelime Listesi Genişletme
The word list contains 545 carefully selected 5-letter English words. To add more words, edit the `words` array in `word_list.rb`.

Kelime listesi özenle seçilmiş 545 adet 5 harfli İngilizce kelime içeriyor. Daha fazla kelime eklemek için `word_list.rb` dosyasındaki `words` array'ini düzenleyin.

### Future Enhancements | Gelecek Geliştirmeler
- [ ] Hard mode implementation
- [ ] Statistics tracking
- [ ] Word difficulty levels
- [ ] Multiplayer support
- [ ] Web interface version

---

**Happy Gaming! | İyi Oyunlar!** 🎮
