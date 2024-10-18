<template>
  <section class="app-introduction">
    <div class="content-wrapper">
      <img loading="lazy" src="https://cdn.builder.io/api/v1/image/assets/TEMP/baf0e9ae19d5ef861a3476ac81055b5a5757cb0f95995f840805729f16b3c176?placeholderIfAbsent=true&apiKey=29c2b81ea8d845cdb584ab3dd360c64a" class="app-logo" alt="Application logo" />
      <div class="app-description">
        <p>L'application a pour but de :<br /><br /></p>
        <ul>
          <li>Vous aider à mieux organiser vos journées</li>
          <li>Faciliter la coordination entre les équipes</li>
          <li>Assurer que le temps de travail est géré de manière équitable pour tous.</li>
        </ul>
      </div>
      <button class="understand-button">J'ai compris !</button>
    </div>
  </section>
</template>

<style scoped>
.app-introduction {
  border-radius: 16px;
  background-color: #343a40;
  display: flex;
  max-width: 830px;
  width: 100%;
  padding: 48px 80px;
}

.content-wrapper {
  display: flex;
  flex-direction: column;
  align-items: center;
  width: 100%;
}

.app-logo {
  aspect-ratio: 1;
  object-fit: contain;
  width: 190px;
  max-width: 100%;
}

.app-description {
  color: #fff;
  margin-top: 30px;
  font: 600 24px/1 Inter, sans-serif;
  text-align: center;
}

.understand-button {
  border-radius: 8px;
  background-color: #2c2c2c;
  margin-top: 50px;
  min-height: 50px;
  width: 174px;
  max-width: 100%;
  padding: 17px 12px;
  border: 1px solid #2c2c2c;
  cursor: pointer;
}
</style>