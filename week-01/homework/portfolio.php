<?php
date_default_timezone_set('Asia/Ho_Chi_Minh');

// Profile details and introduction
$name = 'Hoang Thi Yen Nhi';
$studentId = '23070466';
$initials = 'YN';
$major = 'Management Information Systems';
$bio = "I study $major at VNU International School. "
     . "During my e-commerce internship, I used Excel to summarize sales and learned how online stores track orders.";

// Education and practical training
$education = [
    ['Current', $major, 'VNU International School, Hanoi'],
    ['Completed', 'Upper Secondary Education', 'High school'],
    ['Oct – Nov 2026', 'E-commerce Operations Internship', 'LUGIO Viet Nam Company Limited']
];

// Review these self-assessments and interests before recording.
$skills = [
    'Excel' => 'Intermediate',
    'SQL' => 'Beginner',
    'PHP' => 'Beginner',
    'HTML & CSS' => 'Beginner'
];
$interests = ['Data visualization', 'Online retail', 'Web design'];
$updated = date('d M Y, H:i');
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><?= $name . ' | Portfolio' ?></title>
    <style>
        * { box-sizing: border-box; }
        body { margin: 0; background: #f6f4ed; color: #183f39; font: 16px/1.55 Arial, sans-serif; }
        main { max-width: 940px; margin: 5vh auto; padding: 20px; }
        header, section { border-radius: 22px; padding: 28px; }
        header { background: #15473f; color: white; display: flex; gap: 30px; align-items: center; }
        .portrait { flex: none; width: 115px; height: 115px; border-radius: 50%;
            display: grid; place-items: center; background: #ffca9e; color: #15473f;
            font: italic 48px Georgia, serif; border: 5px double #15473f; }
        small { color: #d2ebae; letter-spacing: 2px; }
        h1, h2 { font-family: Georgia, serif; font-weight: normal; line-height: 1.15; }
        h1 { margin: 8px 0 14px; font-size: clamp(32px, 5vw, 50px); }
        h2 { color: #146355; font-size: 25px; margin: 0 0 18px; }
        p { margin: 0; }
        .columns { display: grid; grid-template-columns: 1.2fr 1fr; gap: 16px; }
        section { margin-top: 16px; background: white; border: 1px solid #e1e4d9; }
        article + article { margin-top: 16px; }
        article span { color: #965024; font-size: 14px; }
        article strong { display: block; }
        ul { list-style: none; margin: 0; padding: 0; }
        .skills li { display: flex; justify-content: space-between; gap: 8px;
            padding: 9px 0; border-bottom: 1px solid #e1e4d9; }
        .skills span { color: #146355; }
        .interests { display: flex; flex-wrap: wrap; gap: 10px; }
        .interests li { background: #e7f1dc; padding: 6px 15px; border-radius: 20px; }
        footer { text-align: right; margin-top: 16px; font-size: 14px; color: #45635b; }
        @media (max-width: 700px) {
            .columns { grid-template-columns: 1fr; gap: 0; }
            header { flex-direction: column; align-items: start; gap: 12px; }
            header, section { padding: 20px; }
        }
    </style>
</head>
<body>
<main>
    <header>
        <div class="portrait" role="img" aria-label="Profile photo placeholder"><?= $initials ?></div>
        <div>
            <small><?= "STUDENT ID · $studentId" ?></small>
            <h1><?= $name ?></h1>
            <p><?= $bio ?></p>
        </div>
    </header>

    <!-- Render one entry for each learning experience and skill. -->
    <div class="columns">
        <section>
            <h2>Education &amp; training</h2>
            <?php foreach ($education as [$period, $course, $school]) { ?>
                <article>
                    <span><?= $period ?></span>
                    <strong><?= $course ?></strong>
                    <p><?= $school ?></p>
                </article>
            <?php } ?>
        </section>
        <section>
            <h2>Technical skills</h2>
            <ul class="skills">
                <?php foreach ($skills as $skill => $level) { ?>
                    <li><?= htmlspecialchars($skill) ?> <span><?= $level ?></span></li>
                <?php } ?>
            </ul>
        </section>
    </div>

    <section>
        <h2>Interests</h2>
        <ul class="interests">
            <?php foreach ($interests as $interest) { ?>
                <li><?= $interest ?></li>
            <?php } ?>
        </ul>
    </section>
    <footer>Last updated: <?= $updated ?></footer>
</main>
</body>
</html>
