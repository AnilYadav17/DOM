<!-- MARKDOWNLINT-DISABLE-->

### DOM

***Document Object Model*** - 
* It is a tree-like representation of a web page.
* It is a programming interface provided by the browser.
* It represents HTML elements as objects, and these objects can be manipulated using JavaScript.
* JS can change the DOM without changing the original file on disk.
---
<br>


### SELECTING HTML ELEMENTS
#### 1.getElementById()
* It selects the elements with the specified id.
```js
let c = document.getElementById("check")
```
* If id not exists then returns NULL.

#### 2.getElementsByClassName()
* It returns an HTML collections of elements matching the specified class name.
```js
let c = document.getElementsByClassName("info")
```

#### 3.getElementsByTagName()
* Its select element based on their tag name.
```js
let c = document.getElementsByTagName("p")
```

#### 4. getQuerySelector()
* It select the first matching element using css selector.
* It no matching element exists then it returns null.

```js
let c = document.querySelector("#container")
let p = container.querySelector("p")
console.log(p.textContent)
```


#### 5. getQuerySelectorAll()
* It selects all the matching elements using css selector.
* If no matching element exists then it returns null.
* Syntax:-
```js
let c = document.querySelectorAll("css-selector")
```


---
<br>

### TEXT CONTENT

* It is used to read or set the text content of an element.

* If we assign a string containing HTML Tags , they are treated a text not passed as HTML Tags.

### INNER HTML

* It is used to read or  set the HTML markup inside an element.

### INNER TEXT

* It is the property which is used to get or set the text content of an element.


