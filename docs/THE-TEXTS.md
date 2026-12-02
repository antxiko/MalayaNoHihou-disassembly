# The texts

The 92 messages are at b7:A880, each ending in 0 (b0:6358 counts them). They are written in hiragana using the half-width kana codes; katakana words (マラヤ, パスワード, ゴールド, カギ) use the font's own letters kept in the ASCII area (The graphics). The text commands (windows, pauses, repeats) are read by b0:521F. Here are the readable ones with their translation; the ones that only draw the marker are left out.

**0x01** (b7:A881) &nbsp; のろわれたまちへ ようこそ... へいわな むらに いつしか まものが すみついてしまったのじゃ ぜひ ちょうろうに あってくれんかのう  
&rarr; Welcome to the cursed town... Somehow, monsters have settled in this peaceful village. Please, go and see the village elder.

**0x02** (b7:A8D0) &nbsp; でんせつのひほうを さがしているのか? おれには よくわからんが となりのまちの じいさんなら なにか しっているかもしれんぞ  
&rarr; Looking for the legendary treasure? I don't know much, but the old man in the next town might know something.

**0x03** (b7:A91B) &nbsp; どうくつの ぬけみちのなかには カギのかかった とびらがある たびに でるなら カギを もっていきなさい  
&rarr; In the cave's passages there is a locked door. If you set out on a journey, take keys with you.

**0x05** (b7:A95A) &nbsp; わしは このむらの ちょうろうじゃ たびびとよ このまほうのけんで じゃあくな まものを ほろぼして このむらに へいわを とりもどしてほしい  
&rarr; I am the elder of this village. Traveller: with this magic sword, destroy the evil monsters and bring peace back to the village.

**0x06** (b7:A9B0) &nbsp; このさきの もりは じゃあくな いきもので いっぱいだ  
&rarr; The forest ahead is full of evil creatures.

**0x07** (b7:A9D1) &nbsp; ちかしつに よっていきなさい なにか やくだつものが あるかもしれん  
&rarr; Drop by the basement: there may be something useful.

**0x08** (b7:A9F8) &nbsp; この いりぐちの ふういんは 3つの せきぞうに まもられている せきぞうを はかいしないと ふういんを とくことは できぬ!  
&rarr; The seal on this entrance is guarded by 3 stone statues. Unless you destroy them, you cannot break the seal!

**0x09** (b7:AA42) &nbsp; ひほうは みつかったかい? そうだ きみに ばくだんを わけてあげよう もっていれば やくにたつはずだぜ  
&rarr; Found the treasure yet? Oh, I know! I'll give you some bombs: they'll come in handy.

**0x0A** (b7:AA86) &nbsp; このまえ、じめんをほっていたら こんなものが でてきたんだ もしかしたら いろいろなばしょに うまっているかも しれないぞ  
&rarr; The other day, digging in the ground, this turned up. Maybe things are buried all over the place.

**0x0C** (b7:AACD) &nbsp; いわのとびらは このすいしょうを つかえば あけることができる ひつようならば もってゆくがよい  
&rarr; The rock door opens with this crystal. Take it if you need it.

**0x0D** (b7:AB0A) &nbsp; でんせつのひほう? それはたぶん マラヤのひほうの ことだろう たかくそびえる やまのいただきに のろわれた だいじいんが あるそのなかの どこかに あるはずだ  
&rarr; The legendary treasure? That must be the treasure of Malaya. On top of the towering mountain there is a great cursed temple: it must be somewhere inside.

**0x0E** (b7:AB6D) &nbsp; やぁ! またあったね きみも マラヤのひほうを さがして いるのかい?  
&rarr; Hey! We meet again. Are you after the treasure of Malaya too?

**0x0F** (b7:AB94) &nbsp; いきどまりの がけのなかには かくされた ぬけあなが あるはずだ ばくだんを つかってみるといい  
&rarr; There should be a hidden passage in the dead-end cliff. Try a bomb.

**0x10** (b7:ABCE) &nbsp; おお! よくここが わかったな! きねんに いいものを あげよう もっていくがいい  
&rarr; Oh! Well done finding this place! I'll give you something nice to remember it by: take it.

**0x11** (b7:ABFE) &nbsp; このまちをぬけると みずうみがある そのしたには きょだいな どうくつが あるときいたことがある  
&rarr; Past this town there is a lake. I've heard there is a huge cave beneath it.

**0x12** (b7:AC37) &nbsp; みずうみを じゆうに あやつる まほうつかいの おばあさんが いると きいたことがあるわ でも わたしは あったことがないの  
&rarr; I've heard of an old sorceress who controls the lake at will, but I've never met her.

**0x13** (b7:AC7F) &nbsp; ほろびた まちへ ようこそ このまちも むかしは へいわだった  
&rarr; Welcome to the ruined town. This town, too, was peaceful once.

**0x14** (b7:ACA3) &nbsp; だいじいんへ たどりつくには いりぐちの ふういんを こわし、 そして とびらのすいしょうを てにいれなけば ならない  
&rarr; To reach the great temple you must break the entrance seal and obtain the door crystal.

**0x15** (b7:ACE6) &nbsp; ほう マラヤのひほうを さがしに いきなさるのか みつけたら わたしにも わけてくれんかのう  
&rarr; Oh, off to find the treasure of Malaya? If you find it, would you share some with me?

**0x16** (b7:AD18) &nbsp; このまちには でたらめな まほうで しょうばいしている まほうつかいが いる きをつけなさい  
&rarr; In this town there is a wizard who peddles bogus magic. Be careful.

**0x17** (b7:AD4D) &nbsp; わたしは まものを おそれて こうして ちていに みをかくして くらしています  
&rarr; I live like this, hidden underground, for fear of the monsters.

**0x18** (b7:AD76) &nbsp; みずうみを あやつる まほうつかいを さがしているんだが どうやら ここにも いないようだ  
&rarr; I'm looking for the sorceress who controls the lake, but it seems she isn't here either.

**0x19** (b7:ADAB) &nbsp; ふういんのことは わからないけど とびらのすいしょうなら たしか、 となりまちの おばあさんが もっているはずよ  
&rarr; I don't know about the seal, but I believe the old woman in the next town has the door crystal.

**0x1A** (b7:ADEA) &nbsp; こら! へやのあかりを かってに けさんでくれ そういえば ちかしつのあかりも つけたままじゃ ついでに けしてきて くれんかのう  
&rarr; Hey! Don't switch off my room light without asking! By the way, I left the basement light on too: could you switch it off while you're at it?

**0x1B** (b7:AE34) &nbsp; だいじいんへの いりぐちは このとおり とざされていおる... やまのちていに ふういんをとく せきぞうが あるときいたことがあるせきぞうを こわすことが できればみちが ひらけるじゃろう  
&rarr; The entrance to the great temple, as you see, is sealed... I've heard that under the mountain there are statues that hold the seal. If you can destroy them, the way will open.

**0x1C** (b7:AEA7) &nbsp; だいじいんへの いりぐちの ふういんをとく せきぞうが このあたりのちていの おくふかくに ねむっていると きいてきたのだが  
&rarr; I came because I heard that the statues holding the seal of the great temple's entrance sleep deep underground around here.

**0x1D** (b7:AEEE) &nbsp; ついに だいじいんへの いりぐちが ひらかれた!  
&rarr; At last the entrance to the great temple has opened!

**0x1E** (b7:AF10) &nbsp; どうしても みずうみのちていに いきなさるのか ?  
&rarr; Are you set on going beneath the lake?

**0x1F** (b7:AF30) &nbsp; わしの おもいちがいじゃったか..  
&rarr; I must have been mistaken...

**0x20** (b7:AF45) &nbsp; わかった わたしのまほうで ふういんを といてしんぜよう...  
&rarr; Very well: with my magic I shall break the seal...

**0x21** (b7:AF6F) &nbsp; ちていへのふういんは とかれたみずうみに いってみるがいい  
&rarr; The seal to the underground is broken. Go to the lake.

**0x22** (b7:AF92) &nbsp; ゆうしゃよ よくぞここまで きた! そのゆうきをたたえて たいりょくを かいふくさせて あげよう  
&rarr; Hero, well done coming this far! In honour of your courage, I shall restore your strength.

**0x23** (b7:AFCB) &nbsp; さいごの たたかいじゃきをつけて いくがいい  
&rarr; This is the final battle: take care.

**0x24** (b7:AFE7) &nbsp; 10ゴ-ルドくれたら いいことを おしえてあげるよ はらいますか ?  
&rarr; Give me 10 gold and I'll tell you something good. Will you pay?

**0x25** (b7:B012) &nbsp; たいしたことじゃ ないからむりにとは いわないよ  
&rarr; It's nothing much, so I won't force you.

**0x26** (b7:B02E) &nbsp; これだけの ゴ-ルドじゃちょっと おしえられないなぁ  
&rarr; I can't tell you for that little gold.

**0x27** (b7:B04F) &nbsp; じつはね となりの ばあさんはくらいところが だいきらいなんだ  
&rarr; Here's the thing: the old woman next door can't stand dark places.

**0x28** (b7:B077) &nbsp; わたしは みずうみを あやつる まほうつかい 20ゴールドだせば ちていへの いりぐちを うかびあがらせて みせよう はらいますか ?  
&rarr; I am the sorceress who controls the lake. For 20 gold I'll make the entrance to the underground rise up. Will you pay?

**0x2A** (b7:B0CA) &nbsp; けち!!  
&rarr; Cheapskate!

**0x2B** (b7:B0D0) &nbsp; す、すまん しっぱいじゃ...  
&rarr; S... sorry, it didn't work...

**0x2C** (b7:B0E3) &nbsp; せいこうじゃ!! いますぐ みずうみへ むかうのじゃ!!  
&rarr; Success! Head to the lake right now!

**0x2D** (b7:B107) &nbsp; それでは えぃっ!  
&rarr; Here goes! Hah!

**0x2E** (b7:B115) &nbsp; わたしは このまちの しょうにんです ばくだん 10こを 20ゴールドで うっていますが おかいに なりますか ?  
&rarr; I am this town's merchant. I sell 10 bombs for 20 gold. Will you buy them?

**0x2F** (b7:B15E) &nbsp; おきゃくさん ゴールドが たりませんよ  
&rarr; You don't have enough gold, sir.

**0x30** (b7:B178) &nbsp; まいど ありがとう こざいます  
&rarr; Thank you very much!

**0x31** (b7:B18D) &nbsp; そんなに もてませんよ  
&rarr; You can't carry that many.

**0x32** (b7:B19A) &nbsp; てづくりのカギは いかがですか? 1こ 30ゴールドで うっています かっていただけますか ?  
&rarr; How about a handmade key? 30 gold each. Will you buy one?

**0x33** (b7:B1D7) &nbsp; ゴールドが たりませんよ  
&rarr; You don't have enough gold.

**0x34** (b7:B1E8) &nbsp; まいど ありがとう こざいます  
&rarr; Thank you very much!

**0x35** (b7:B1FD) &nbsp; わたしの まほうで たいりょくを かいふくさせて あげよう しかし、 40ゴールドが ひつようじゃ! はらいますか ?  
&rarr; My magic will restore your strength, but it costs 40 gold! Will you pay?

**0x36** (b7:B244) &nbsp; ゴールドが たりません  
&rarr; You don't have enough gold.

**0x37** (b7:B254) &nbsp; いやなら むりにとは いわん  
&rarr; If you don't want to, I won't force you.

**0x38** (b7:B264) &nbsp; きずついたら いつでもきなさい  
&rarr; If you get hurt, come back any time.

**0x39** (b7:B277) &nbsp; はい  いいえ  
&rarr; Yes / No

**0x3A** (b7:B287) &nbsp; カギがないので あけられない  
&rarr; You have no key, so it can't be opened.

**0x3B** (b7:B29E) &nbsp; とびらには カギが かかっている カギを つかいますか ?  
&rarr; The door is locked. Use a key?

**0x3C** (b7:B2C6) &nbsp; -- パスワード --  
&rarr; -- PASSWORD --

**0x3D** (b7:B2D5) &nbsp; CLEAR !  
&rarr; CLEAR!

**0x3E** (b7:B2DE) &nbsp; STAGE  
&rarr; STAGE

**0x46** (b7:B347) &nbsp; ゆうしゃは でんせつのひほうを もとめて ある ちいさなまちに おりたった しかし、そこに まちうけていたものは...  
&rarr; The hero, seeking the legendary treasure, arrived at a small town. But what awaited him there...

**0x47** (b7:B38B) &nbsp; ゆうしゃは ふかでのきずを おい でんせつのひほうに たどりつくことなく いきたえて しまった...  
&rarr; Mortally wounded, the hero perished without ever reaching the legendary treasure...

**0x48** (b7:B3C8) &nbsp; W  
&rarr; W (the secret screen selector)

**0x49** (b7:B3CB) &nbsp; ◎123456789ABCDEFGHIJKLMNOPQRSTU  
&rarr; The password alphabet: ◎, 1-9 and A-U (32 letters)

**0x4B** (b7:B3F1) &nbsp; パスワードを にゅうりょくしてください  
&rarr; Enter the password

**0x4C** (b7:B40E) &nbsp; パスワードを ていせいしてください  
&rarr; Correct the password

**0x4D** (b7:B429) &nbsp; パスワードが まちがっています  
&rarr; The password is wrong

**0x59** (b7:B505) &nbsp; きさま! なにものだ! ここから さきは われら まおうさまの へや なにがあっても とうすわけには いかぬ!  
&rarr; You! Who are you?! Beyond here lies the chamber of our demon lord: whatever happens, I shall not let you through!

**0x5A** (b7:B546) &nbsp; おや!? じめんのしたに なにか あるようだ...  
&rarr; Oh! There seems to be something under the ground...

**0x5B** (b7:B564) &nbsp; どうやら さきをこされたようだな... しかし、あの まおうを たおしてしまうとは おどろきの ひとことだよこれから どうするつもりだい?おれは また どこかにねむるひほうを もとめて たびにでるよまた どこかで あえるのをたのしみに してるぜ!  
&rarr; Looks like someone beat me to it... But to think you defeated that demon lord... what a surprise! What will you do now? I'm off on another journey, after some other treasure sleeping somewhere. Hope we meet again!

## The ending

The ending text (b7:A600, written by b0:7A25 scrolling over the water):

> ゆうしゃは マラヤのひほうを しはいしていた じゃあくなまものを ほろぼすことに せいこうした ふるびた たからのはこをあけると なかには あふれんばかりの ざいほうが みちあふれていた しかし ゆうしゃは ざいほうのなかから かざりけのない ちいさな{3B}{3C}{3D}{3E}{3F}を てにとると そのばを あとにした... かくして このちほうの まちやむらにも ふたたび へいわなひびが おとずれ マラヤのひほうも ちていのおくふかくで ふかいねむりに ついた そして ゆうしゃも あらたなざいほうを もとめて はてしない たびじに ついた...

The hero succeeded in destroying the evil monsters that ruled over the treasure of Malaya. When he opened the old chest, it was overflowing with riches. But from among them the hero took only a small, plain necklace, and left... And so peaceful days returned to the towns and villages of this land, and the treasure of Malaya fell into a deep sleep far beneath the earth. And the hero set off on an endless road in search of new treasures...

## The credits

Right after it, at b7:A733: PRODUCER Masa Hirano, Seiichi Nakajima / PROGRAMMER Makoto Ichinoseki / SCENARIO Makoto Ichinoseki, Tony Arimoto / ENEMY CHARACTER DESIGN Hiroshi Ino / GRAPHIC DESIGN Makoto Ichinoseki / MUSIC COMPOSER Takeshi Yasuda / PROMOTER Mutsuko Arata / DIRECTOR Kazuhiko Arimoto / (C) 1988 Pony Canyon.
