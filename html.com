<!DOCTYPE html>
<html>
<head>
    <title>For You ❤️</title>
    <style>
        body {
            background-color: #1a0a0a;
            color: #ff4d6d;
            font-family: 'Georgia', serif;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            height: 100vh;
            margin: 0;
            overflow: hidden;
            text-align: center;
        }
        #display-text { font-size: 1.8rem; margin-bottom: 40px; min-height: 80px; padding: 0 20px; line-height: 1.4; }
        .btn-container { display: flex; gap: 15px; justify-content: center; min-height: 50px; flex-wrap: wrap; }
        button {
            padding: 12px 25px; font-size: 1.1rem; background: transparent;
            border: 2px solid #ff4d6d; color: #ff4d6d; border-radius: 50px;
            cursor: pointer; opacity: 0; transform: scale(0);
            transition: all 0.5s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            display: none;
        }
        button.show { display: inline-block; opacity: 1; transform: scale(1); }
        #flower { font-size: 5rem; display: none; margin-bottom: 20px; }
        .fade-screen { transition: opacity 2s; opacity: 1; }
        .hidden { opacity: 0; }
    </style>
</head>
<body id="main-body">

    <div id="flower">🌹</div>
    <div id="display-text"></div>
    <div class="btn-container" id="btn-box"></div>

    <script>
        const displayText = document.getElementById('display-text');
        const btnBox = document.getElementById('btn-box');
        const flower = document.getElementById('flower');
        const body = document.getElementById('main-body');

        function typeMessage(text, callback) {
            displayText.innerHTML = "";
            let i = 0;
            const timer = setInterval(() => {
                if (i < text.length) {
                    displayText.innerHTML += text.charAt(i);
                    i++;
                } else {
                    clearInterval(timer);
                    if (callback) setTimeout(callback, 800);
                }
            }, 50);
        }

        function clearButtons() { btnBox.innerHTML = ""; }

        function createButton(text, onClick) {
            const btn = document.createElement('button');
            btn.innerHTML = text;
            btn.onclick = onClick;
            btnBox.appendChild(btn);
            setTimeout(() => btn.classList.add('show'), 100);
        }

        // --- STORY FLOW ---
        function start() {
            typeMessage("haiii 🙂", () => createButton("helouu", step2));
        }

        function step2() {
            clearButtons();
            typeMessage("ar yu okey??", () => {
                createButton("nou", step3_sad);
                createButton("yiss", step4_happy);
            });
        }

        function step3_sad() {
            clearButtons();
            typeMessage("awww 🙁", () => {
                setTimeout(() => {
                    flower.style.display = "block";
                    typeMessage("here for yu :))");
                }, 2000);
            });
        }

        function step4_happy() {
            clearButtons();
            typeMessage("Heiyyy i rilli layk yuu ive been thinking on yu all nayht hugging a pillow thinking it was yu wen yu messaged mei my face sparked layk a sunn full of joy layk i havent seen yu for ages am trying to do my best so yu can be happi :))", () => {
                createButton("next", step5);
            });
        }

        function step5() {
            clearButtons();
            typeMessage("yu know i jast realised that we texting eachother takes 3hrs andd remember that i make yu laughh through jokes:)) yess i layk those everytime i see yu in person i cany stop luking at yu becuzz yu have such a bright face", () => {
                createButton("thats sweet 🙂", step6);
                createButton("awww how sweet", step6);
            });
        }

        function step6() {
            clearButtons();
            typeMessage("thats everything i can only sayyy", () => {
                setTimeout(() => {
                    body.classList.add('hidden');
                    setTimeout(step7, 2000);
                }, 1000);
            });
        }

        function step7() {
            body.classList.remove('hidden');
            typeMessage("baiii", () => {
                createButton("bay bayy :)))", step8);
            });
        }

        function step8() {
            clearButtons();
            typeMessage("mwahh i lab yuu", () => {
                createButton("lab yu too 🙂", () => {
                    clearButtons();
                    typeMessage("❤️");
                });
            });
        }

        window.onload = start;
    </script>
</body>
</html>
