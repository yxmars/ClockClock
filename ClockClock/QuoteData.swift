//
//  QuoteData.swift
//  ClockClock
//
//  Created by 袁星 on 2026/4/29.
//

import Foundation

struct Quote {
    let text: String
    let author: String
}

let quotes: [Quote] = [
    // 励志与梦想
    Quote(text: "未来属于那些\n相信梦想之美的人。", author: "埃莉诺·罗斯福"),
    Quote(text: "成功不是终点，\n失败也并非末日，\n继续前行的勇气才最重要。", author: "温斯顿·丘吉尔"),
    Quote(text: "你所能给予他人\n最好的礼物，\n是你自己的进步。", author: "拉尔夫·沃尔多·爱默生"),
    Quote(text: "生命中最重要的事，\n是找到你的热情所在，\n然后全力以赴。", author: "毕加索"),
    Quote(text: "每一个你所见到的成年人，\n都曾是一个孩子。", author: "安托万·德·圣埃克苏佩里"),
    Quote(text: "Don't watch the clock;\ndo what it does.\nKeep going.", author: "Sam Levenson"),
    Quote(text: "The secret of getting ahead\nis getting started.", author: "Mark Twain"),
    Quote(text: "It always seems impossible\nuntil it's done.", author: "Nelson Mandela"),
    Quote(text: "Believe you can\nand you're halfway there.", author: "Theodore Roosevelt"),
    Quote(text: "In the middle of\nevery difficulty\nlies opportunity.", author: "Albert Einstein"),

    // 哲学与人生
    Quote(text: "我思故我在。", author: "勒内·笛卡尔"),
    Quote(text: "知道自己无知，\n才是真正的智慧。", author: "苏格拉底"),
    Quote(text: "人生如逆旅，\n我亦是行人。", author: "苏轼"),
    Quote(text: "不以物喜，\n不以己悲。", author: "范仲淹"),
    Quote(text: "己所不欲，\n勿施于人。", author: "孔子"),
    Quote(text: "路漫漫其修远兮，\n吾将上下而求索。", author: "屈原"),
    Quote(text: "天行健，君子以\n自强不息。", author: "《周易》"),
    Quote(text: "The unexamined life\nis not worth living.", author: "Socrates"),
    Quote(text: "We are what we\nrepeatedly do.\nExcellence is a habit.", author: "Aristotle"),
    Quote(text: "The only way to do\ngreat work is to love\nwhat you do.", author: "Steve Jobs"),

    // 时间与当下
    Quote(text: "时间是最公平的，\n给每个人同样的二十四小时。", author: "佚名"),
    Quote(text: "活在当下，\n这是我们拥有的唯一时刻。", author: "西藏谚语"),
    Quote(text: "昨日已逝，\n明日未至，\n我们只有今天。", author: "特蕾莎修女"),
    Quote(text: "Time you enjoy wasting\nis not wasted time.", author: "Bertrand Russell"),
    Quote(text: "Lost time is never\nfound again.", author: "Benjamin Franklin"),
    Quote(text: "The present moment\nalways will have been.", author: "Marcus Aurelius"),
    Quote(text: "Yesterday is history,\ntomorrow is a mystery,\ntoday is a gift.", author: "Alice Morse Earle"),
    Quote(text: "Time flies over us,\nbut leaves its shadow behind.", author: "Nathaniel Hawthorne"),
    Quote(text: "How we spend our days\nis how we spend our lives.", author: "Annie Dillard"),
    Quote(text: "The two most powerful warriors\nare patience and time.", author: "Leo Tolstoy"),

    // 艺术与创造力
    Quote(text: "艺术是让\n日常生活变得美好的方式。", author: "约翰·罗斯金"),
    Quote(text: "创造力是\n将现有事物以\n新的方式联结。", author: "史蒂夫·乔布斯"),
    Quote(text: "Creativity is intelligence\nhaving fun.", author: "Albert Einstein"),
    Quote(text: "Art enables us to find\nourselves and lose ourselves\nat the same time.", author: "Thomas Merton"),
    Quote(text: "Every artist was first\nan amateur.", author: "Ralph Waldo Emerson"),
    Quote(text: "Imagination is more important\nthan knowledge.", author: "Albert Einstein"),
    Quote(text: "The role of art is to make\na world which can be felt.", author: "Janet Wolff"),
    Quote(text: "一切艺术都是\n情感的表达。", author: "托尔斯泰"),
    Quote(text: "没有伟大的意志力，\n便没有真正的艺术。", author: "巴尔扎克"),
    Quote(text: "灵感就是\n当你努力工作时\n突然造访的客人。", author: "柴可夫斯基"),

    // 学习与成长
    Quote(text: "学而不思则罔，\n思而不学则殆。", author: "孔子"),
    Quote(text: "读万卷书，\n行万里路。", author: "刘彝"),
    Quote(text: "吾生也有涯，\n而知也无涯。", author: "庄子"),
    Quote(text: "Live as if you were to die\ntomorrow. Learn as if you\nwere to live forever.", author: "Mahatma Gandhi"),
    Quote(text: "Education is not the\nfilling of a pail,\nbut the lighting of a fire.", author: "W.B. Yeats"),
    Quote(text: "The more that you read,\nthe more things you will know.", author: "Dr. Seuss"),
    Quote(text: "An investment in knowledge\npays the best interest.", author: "Benjamin Franklin"),
    Quote(text: "The beautiful thing about\nlearning is that nobody\ncan take it away from you.", author: "B.B. King"),
    Quote(text: "知识就是力量。", author: "弗朗西斯·培根"),
    Quote(text: "三人行，\n必有我师焉。", author: "孔子"),

    // 勇气与坚持
    Quote(text: "千里之行，\n始于足下。", author: "老子"),
    Quote(text: "不积跬步，\n无以至千里。", author: "荀子"),
    Quote(text: "Courage is not the absence\nof fear, but the triumph\nover it.", author: "Nelson Mandela"),
    Quote(text: "Fall seven times,\nstand up eight.", author: "Japanese Proverb"),
    Quote(text: "It does not matter how\nslowly you go as long\nas you do not stop.", author: "Confucius"),
    Quote(text: "The harder the conflict,\nthe more glorious\nthe triumph.", author: "Thomas Paine"),
    Quote(text: "You miss 100% of the shots\nyou don't take.", author: "Wayne Gretzky"),
    Quote(text: "Success is stumbling from\nfailure to failure with no\nloss of enthusiasm.", author: "Winston Churchill"),
    Quote(text: "坚持就是胜利。", author: "温斯顿·丘吉尔"),
    Quote(text: "有志者，事竟成。", author: "《后汉书》"),

    // 爱与善良
    Quote(text: "爱是恒久忍耐，\n又有恩慈。", author: "《圣经·哥林多前书》"),
    Quote(text: "Be kind, for everyone you\nmeet is fighting a hard\nbattle you know nothing about.", author: "Plato"),
    Quote(text: "Darkness cannot drive out\ndarkness; only light can do that.", author: "Martin Luther King Jr."),
    Quote(text: "We accept the love we think\nwe deserve.", author: "Stephen Chbosky"),
    Quote(text: "The best thing to hold\nonto in life is each other.", author: "Audrey Hepburn"),
    Quote(text: "爱别人，是件令人\n快乐的事。", author: "拉宾德拉纳特·泰戈尔"),
    Quote(text: "仁者爱人。", author: "孟子"),
    Quote(text: "赠人玫瑰，\n手留余香。", author: "西方谚语"),
    Quote(text: "In the end, only three things\nmatter: how much you loved,\nhow gently you lived,\nhow gracefully you let go.", author: "Buddha"),
    Quote(text: "Love is not about\npossession, it's about\nappreciation.", author: "Osho"),

    // 自然与宇宙
    Quote(text: "仰观宇宙之大，\n俯察品类之盛。", author: "王羲之"),
    Quote(text: "Look deep into nature,\nand then you will understand\neverything better.", author: "Albert Einstein"),
    Quote(text: "The earth has music for\nthose who listen.", author: "George Santayana"),
    Quote(text: "In every walk with nature,\none receives far more than\nhe seeks.", author: "John Muir"),
    Quote(text: "The clearest way into the\nUniverse is through a\nforest wilderness.", author: "John Muir"),
    Quote(text: "采菊东篱下，\n悠然见南山。", author: "陶渊明"),
    Quote(text: "天地有大美\n而不言。", author: "庄子"),
    Quote(text: "大自然是宇宙中\n最伟大的老师。", author: "达·芬奇"),
    Quote(text: "We do not inherit the earth\nfrom our ancestors;\nwe borrow it from our children.", author: "Native American Proverb"),
    Quote(text: "The sun, with all those\nplanets revolving around it,\ncan still ripen a bunch of grapes.", author: "Galileo Galilei"),

    // 智慧与简单
    Quote(text: "大道至简。", author: "老子"),
    Quote(text: "少则得，多则惑。", author: "老子"),
    Quote(text: "Simplicity is the ultimate\nsophistication.", author: "Leonardo da Vinci"),
    Quote(text: "Perfection is achieved not\nwhen there is nothing more to\nadd, but when there is nothing\nleft to take away.", author: "Antoine de Saint-Exupéry"),
    Quote(text: "The wisest are the most\nannoyed at the loss of time.", author: "Dante Alighieri"),
    Quote(text: "Wise men speak because they\nhave something to say;\nfools because they have\nto say something.", author: "Plato"),
    Quote(text: "知人者智，\n自知者明。", author: "老子"),
    Quote(text: "上善若水。", author: "老子"),
    Quote(text: "满招损，谦受益。", author: "《尚书》"),
    Quote(text: "The quieter you become,\nthe more you can hear.", author: "Ram Dass"),

    // 变化与适应
    Quote(text: "变是永恒的。", author: "赫拉克利特"),
    Quote(text: "No man ever steps in the\nsame river twice, for it's\nnot the same river and\nhe's not the same man.", author: "Heraclitus"),
    Quote(text: "It is not the strongest\nspecies that survive, nor the\nmost intelligent, but the one\nmost responsive to change.", author: "Charles Darwin"),
    Quote(text: "The secret of change is\nto focus all of your energy,\nnot on fighting the old,\nbut on building the new.", author: "Socrates"),
    Quote(text: "人不能两次踏入\n同一条河流。", author: "赫拉克利特"),
    Quote(text: "穷则变，变则通，\n通则久。", author: "《周易》"),
    Quote(text: "Life is about accepting\nthe challenges along the way,\nchoosing to keep moving forward,\nand savouring the journey.", author: "Roy T. Bennett"),
    Quote(text: "适应变化，\n方能成就大事。", author: "达尔文"),
    Quote(text: "When we are no longer able\nto change a situation, we are\nchallenged to change ourselves.", author: "Viktor Frankl"),
    Quote(text: "生命不在于\n拥有多少，\n而在于感受多少。", author: "玛雅·安吉罗"),
]
