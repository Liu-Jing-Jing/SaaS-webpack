(function () {
  var data = {
    Chrome: {
      version: 32,
      data: {
        Vue: 467.46250000578584,
        Backbone: 887.9549000077532,
        Knockout: 423.5067999965395,
        Ember: 2570.5534000022453,
        Angular: 2097.935900001903,
        React: 1883.75129999622,
        Om: 496.92529999592807,
      },
    },
    Firefox: {
      version: 26,
      data: {
        Vue: 668.3608821000048,
        Backbone: 864.388752700001,
        Knockout: 613.008195500002,
        Ember: 3849.261526499997,
        Angular: 2082.7088436999907,
        React: 1390.0224192000073,
        Om: 621.8296304999991,
      },
    },
    Safari: {
      version: 7,
      data: {
        Vue: 257.9,
        Backbone: 869.7,
        Knockout: 560.6,
        Ember: 1981.4,
        Angular: 1702.7,
        React: 983.8,
        Om: 537.7,
      },
    },
  };
  // 兼容IE7的写法
  function querySelectorAllCompat(root, selector) {
    // 如果浏览器支持 querySelectorAll，则直接使用
    if (root.querySelectorAll) {
      return root.querySelectorAll(selector);
    }

    // 否则，手动实现兼容逻辑
    var matchingElements = [];
    var allElements = root.getElementsByTagName("*");

    // 遍历所有元素，检查是否匹配选择器
    for (var i = 0, n = allElements.length; i < n; i++) {
      var element = allElements[i];
      // 简单匹配类名（这里以类选择器为例，如 ".bar"）
      // 注意：这只是一个基础实现，对于复杂选择器可能需要更复杂的逻辑
      if (
        element.className &&
        element.className.split(" ").indexOf(selector) !== -1
      ) {
        matchingElements.push(element);
      }
    }

    return matchingElements;
  }


  var container = document.getElementById("benchmark-results");
  data.Average = calcAverage(data);
  for (var key in data) {
    container.appendChild(buildEntry(key, data[key].version, data[key].data));
  }
  function buildEntry(browser, version, data) {
    var li = document.createElement("LI");
    li.textContent = browser + " " + (version || "");
    li.appendChild(buildList(data));
    return li;
  }
  function buildList(data) {
    var list = document.createElement("UL"),
      li,
      time,
      max = 0,
      min = Infinity;
      var index = 0
      
    for (var key in data) {
      time = data[key];
      // 设置最大最小值
      if (time > max) max = time;
      if (time < min) min = time;
    }

    for (var key in data) {
      time = data[key];
      // if (index === 0) {
      //   max = time;
      //   min = time
      // }
      var pct = ~~(time / max * 100)
      li = document.createElement("LI");
      li.innerHTML =
        '<span class="framework">' +
        key +
        "</span>" +
        '<span class="time">' +
        time.toFixed(2) +
        "ms</span>" +
        '<span class="'+ (time == min ? 'bar min': 'bar') + '" data-time="' +
        time +
        '"><span class="inner" style="width:' +  pct + '%"></span></span>';


      index ++
      list.appendChild(li);
    }
    return list
  }
  function calcAverage(data) {
    var output = {},
      numBrowsers = 0;
    for (var browser in data) {
      if (browser.charAt(0) === "_") continue;
      numBrowsers++;
      for (var framework in data[browser].data) {
        output[framework] = output[framework] || 0;
        output[framework] += data[browser].data[framework];
      }
    }
    for (var framework in output) {
      output[framework] = output[framework] / numBrowsers;
    }
    return { data: output };
  }
})();
