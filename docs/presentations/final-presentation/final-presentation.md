---
marp: true
theme: gaia
style: |
    @import url('https://fonts.googleapis.com/css2?family=Fredoka:wght@400;700&family=Lexend:wght@300;400;600&family=VT323&display=swap');
    
    :root {
        --text: #F6F0D7;
        --text-muted: #bab89e;
        --primary: #99AD7A;
        --secondary: #546B41;
        --accent: #db9bb2;
        --accent-2: #F2C94C;
        --background: #6d7b5e;
        --background-2: #454e3a;

        --font-title: 'Fredoka', sans-serif;
        --font-body: 'Lexend', sans-serif;
        --font-pixel: 'VT323', monospace;
    }
    h1 {
        font-size: 50px;
        font-family: var(--font-title);
        color: var(--accent);
    }
    section.invert h1 {
        color: var(--primary);
    }
    h2 {
        font-size: 45px;
        font-family: var(--font-pixel);
    }
    section.invert h2 {
        color: var(--primary);
    }
    section {
        font-size: 30px;
        font-family: var(--font-body);
        background: url('assets/background.png');
        background-size: cover;
        color: var(--text);
    }
    section.invert {
        background: url('assets/background-invert.png') center center no-repeat;
        background-size: cover;
    }
    pre {
        border-radius: .4em;
        background: var(--text);
    }
    pre code {
        color: var(--background);
    }
    section.invert pre code {
        color: var(--background-2);
    }
    code {
        border-radius: 0.6em;
    }

---
<style>
  @import 'https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.3.0/css/all.min.css';
  img {
    background-color: transparent!important;
  }

</style>

<img src="..\..\..\assets\logo\banner\banner-alt.png" alt="Project Flowering banner" style="width: 100%; height: auto; margin-top: 1.5em;">

&nbsp; <span style="color: var(--text-muted);">Adriano Elias Andrade</span>
&nbsp; <span style="color: var(--text-muted);">Diogo Ribeiro de Faria</span>
&nbsp; <span style="color: var(--text-muted);">Guilherme Henrique Vasconcelos da Cunha</span>
&nbsp; <span style="color: var(--text-muted);">Wilson Kazuo Mizutani (orientador)</span>

---
<!-- _class: invert -->
<center style="margin-bottom: 2.25em; margin-top: -1.3em;">

# Aplicações de Computação Gráfica na construção de visuais estilizados, level design e jogabilidade para um jogo 3D

<img src="assets\main-menu.png" alt="main-menu" style="width: 1010px; height: auto; border-radius: 0.6em; margin-top: 0.67em;">
</center>

---
# <i class="fas fa-clipboard-list"></i>&nbsp;&nbsp;Tópicos abordados

<div style="text-align: center; display: flex; justify-content: center; align-items: center; padding: -5; margin: -10; margin-top: 1em;">

<div style="margin-right: 50px;">

## <i class="fas fa-gamepad"></i>&nbsp;Jogabilidade
<img src="../../poster/figures/cave-jump.png" alt="Cave Jump" style="width: 350px; height: auto; border-radius: 0.3em; margin-top: 1em;">

</div>

<div style="margin-right: 50px;">

## <i class="fas fa-puzzle-piece"></i>&nbsp;Level Design
<img src="assets/level-design.png" alt="Level Design" style="width: 350px; height: auto; border-radius: 0.3em; margin-top: 1em;">

</div>

<div>

## <i class="fas fa-brush"></i>&nbsp;Visuais
<img src="assets/forest-rain.png" alt="Forest Rain" style="width: 350px; height: auto; border-radius: 0.3em; margin-top: 1em;">
</div>

</div>

---
<!-- _class: invert -->

# <i class="fas fa-gamepad"></i>&nbsp;&nbsp;Isometria

	 A projeção ortogonal preserva as proporções dos objetos e permite uma visão ampla do ambiente 

<div style="text-align: center; display: flex; justify-content: center; align-items: center; padding: 5; margin: -10; margin-top: 1em;">


<img src="assets/front-shot.png" alt="Front Shot" style="width: 567px; height: auto; border-radius: 0.6em; margin-right: 45px;">

<img src="assets/side-shot.png" alt="Side Shot" style="width: 567px; height: auto; border-radius: 0.6em;">

</div>

---
# <i class="fas fa-diagram-project"></i>&nbsp;&nbsp;Progressão

<center>

<img src="assets/progression-diagram.png" alt="Progression Diagram" style="width: 950px; height: auto; margin-top: 1.3em;">

</center>

---
<!-- _class: invert -->

# <i class="fas fa-campground"></i>&nbsp;&nbsp;Prólogo

<div style="text-align: center; display: flex; justify-content: center; align-items: center; padding: 5; margin: -10; margin-top: .67em; margin-bottom: 1.3em;">



<img src="assets/village-dialog.png" alt="Village Dialog" style="width: 567px; height: auto; border-radius: 0.3em; margin-right: 45px;">

<img src="assets/village-farewell.png" alt="Village Farewell" style="width: 567px; height: auto; border-radius: 0.3em;">

</div>

	  A aranha roubou a primavera, cabe a você derrotá-la e recuperar a estação das flores

---
# <i class="fas fa-mountain-sun"></i>&nbsp;&nbsp;Montanha

<div style="text-align: center; display: flex; justify-content: center; align-items: center; padding: 5; margin: -10; margin-top: .67em; margin-bottom: 1.3em;">



<img src="assets/blocking.png" alt="Blocking" style="width: 567px; height: auto; border-radius: 0.3em; margin-right: 45px;">

<img src="assets/sliding.png" alt="Sliding" style="width: 567px; height: auto; border-radius: 0.3em;">

</div>

	   Um estágio com foco em movimentação e introdução das noções básicas de jogabilidade

---
<!-- _class: invert -->

# <i class="fas fa-dungeon"></i>&nbsp;&nbsp;Caverna

	  Implementação de mecânicas de combate interativo e maior foco em resolução de puzzles

<div style="text-align: center; display: flex; justify-content: center; align-items: center; padding: 5; margin: -10; margin-top: 1em;">


<img src="assets/slashing.png" alt="Slashing" style="width: 567px; height: auto; border-radius: 0.3em; margin-right: 45px;">

<img src="assets/pushing.png" alt="Pushing" style="width: 567px; height: auto; border-radius: 0.3em;">

</div>

---
# <i class="fas fa-tree"></i>&nbsp;&nbsp;Floresta

<div style="text-align: center; display: flex; justify-content: center; align-items: center; padding: 5; margin: -10; margin-top: .67em; margin-bottom: 1.3em;">



<img src="assets/stunning.png" alt="Stunning" style="width: 567px; height: auto; border-radius: 0.3em; margin-right: 45px;">

<img src="assets/lightning.png" alt="Lightning" style="width: 567px; height: auto; border-radius: 0.3em;">

</div>

	   Aprofundamento das mecânicas de combate, com maior enfase na exploração do estágio

---
<!-- _class: invert -->

# <i class="fas fa-skull"></i>&nbsp;&nbsp;Chefe e Epílogo

<div style="text-align: center; display: flex; justify-content: center; align-items: center; padding: 5; margin: -10; font-size: 400px;">
? ? ?
</div>

---
# <i class="fas fa-sitemap"></i>&nbsp;&nbsp;Hierarquia de Classes dos Personagens

<center>

<img src="assets/class-diagram.png" alt="Class Diagram" style="width: 910px; height: auto; margin-top: 1.3em;">

</center>

---
<!-- _class: invert -->

# <i class="fas fa-robot"></i>&nbsp;&nbsp;Comportamento dos Inimigos

<div style="text-align: center; display: flex; justify-content: center; align-items: center; padding: 5; margin: -10; margin-top: .5em;">



<img src="assets/enemy-areas.png" alt="Enemy Areas" style="width: 450px; height: auto; border-radius: 0.6em; margin-right: 45px;">

<img src="assets/enemy-areas-top-view.png" alt="Enemy Areas - Top View" style="width: 450px; height: auto; border-radius: 0.6em;">

</div>

	 Azul representa a área de perseguição do inimigo; vermelho representa a área de ataque

---
# <i class="fas fa-cogs"></i>&nbsp;&nbsp;Colisões e Interações

	 Cada objeto pertence a uma ou mais camadas de colisão, que definem como ele interage com outros objetos 

<div style="text-align: center; display: flex; justify-content: center; align-items: center; padding: 5; margin: -10; margin-top: 1em;">




<img src="assets/roly-rolling-before.png" alt="Roly Poly Rolling Before" style="width: 567px; height: auto; border-radius: 0.3em; margin-right: 45px;">

<img src="assets/roly-rolling-after.png" alt="Roly Poly Rolling After" style="width: 567px; height: auto; border-radius: 0.3em;">

</div>

---
<!-- _class: invert -->

# <i class="fas fa-cogs"></i>&nbsp;&nbsp;Colisões e Interações

<div style="text-align: center; display: flex; justify-content: center;padding: 5; margin: -10; margin-bottom: 1.3em;">

<div style="text-align: left; margin-right: 50px; font-size: 34px;">

- ##  <span style="color: var(--accent-2);">Hitbox</span><span style="margin-left: 0.1em; color: var(--text); font-family: var(--font-body);">:</span>
	- Área na qual a entidade causa dano

- ## <span style="color: #458ad2;">Hurtbox</span><span style="margin-left: 0.1em; color: var(--text); font-family: var(--font-body);">:</span>
	- Área na qual a entidade recebe dano

</div>

<img src="assets/collision-boxes.png" alt="Collision Boxes" style="width: 530px; height: auto; border-radius: 1em; margin-top: 0.8em;">

</div>

---
# <i class="fas fa-paintbrush"></i>&nbsp;&nbsp; Visão Artística

	  A visão artística do jogo é inspirada em gráficos cartunescos com estilo pós realista

<div style="text-align: center; display: flex; justify-content: center; align-items: center; padding: 5; margin: -10; margin-top: 1em;">


<img src="assets/post-realism.png" alt="Post Realism" style="width: 567px; height: auto; border-radius: 0.3em; margin-right: 45px;">

<img src="assets/posterization.png" alt="Posterization" style="width: 567px; height: auto; border-radius: 0.3em;">

</div>

---
<!-- _class: invert -->

# <i class="fas fa-cube"></i>&nbsp;&nbsp; Shaders e Materiais

<div style="text-align: center; display: flex; justify-content: center; align-items: center; padding: 5; margin: -10; margin-top: 1.5em; margin-bottom: 1.5em;">


<img src="assets/depth-buffer.png" alt="Depth Buffer" style="width: 390px; height: auto; border-radius: 0.6em; margin-right: 25px;">

<img src="assets/normal-buffer.png" alt="Normal Buffer" style="width: 390px; height: auto; border-radius: 0.6em; margin-right: 25px;">

<img src="assets/outlines.png" alt="Outlines" style="width: 390px; height: auto; border-radius: 0.6em;">

</div>

<center>
As diferenças de profundidade e normais servem para calcular o contorno aproximado dos objetos, que é então suavizado e colorido
</center>


---
# <i class="fas fa-cube"></i>&nbsp;&nbsp; Shaders e Materiais

<center>
<img src="assets\shaders-and-materials.png" alt="main-menu" style="width: 1210px; height: auto; margin-top: 2.3em; margin-left: -1.2em; margin-bottom: 1.5em;">
</center>

- Texturas 2D e 3D (ex: voronoi)
- Cálculo "falso" de reflexões a partir da câmera
- Operações matriciais na pipeline de computação gráfica
- Composição final com visualização em tempo real de variáveis

---
<!-- _class: invert -->

# <i class="fas fa-map"></i>&nbsp;&nbsp; Level Design

	    	 Mecânicas simples são trabalhadas para compor desafios mais complexos

<div style="text-align: center; display: flex; justify-content: center; align-items: center; padding: 5; margin: -10; margin-top: 1.5em;">


<img src="assets/pillar-gym.png" alt="Pillar Gym" style="width: 567px; height: auto; border-radius: 0.3em; margin-right: 45px;">

<img src="assets/pillar-cave.png" alt="Pillar Cave" style="width: 567px; height: auto; border-radius: 0.3em;">

</div>

---
# <i class="fas fa-map"></i>&nbsp;&nbsp; Unindo Visão Artística ao Level Design

<div style="text-align: center; display: flex; justify-content: center; align-items: center; padding: 5; margin: -10; margin-top: 1.5em; margin-bottom: 1.5em;">


<img src="assets/forest-lights.png" alt="Forest Lights" style="width: 390px; height: auto; border-radius: 0.6em; margin-right: 25px;">

<img src="assets/cave-lights.png" alt="Cave Lights" style="width: 390px; height: auto; border-radius: 0.6em; margin-right: 25px;">

<img src="assets/godrays.png" alt="Godrays" style="width: 390px; height: auto; border-radius: 0.6em;">

</div>

Os elementos visuais são utilizados tanto para guiar o jogador quanto para criar uma ambientação única para cada estágio, reforçando a narrativa do jogo.

---
<!-- _class: invert -->

# <i class="fas fa-gamepad"></i>&nbsp;&nbsp; Convidamos todos a experimentar o jogo!

- Data de lançamento: 16/12/2026

<center>

<a href="https://milas-ai.github.io/project-flowering/">
<img src="../../poster/figures/site-qrcode.png" alt="Site QR Code" style="width: 400px; height: auto; margin-top: 0.67em; border-radius: 0.6em;">
</a>

</center>
