import React, { useState, useEffect } from 'react';

const Radio = ({ options, value, fill_mode = false, fill_placeholder = '其他', fill_label = '其他', onChange }) => {
  const [uuid] = useState(Math.random().toString(36).substring(3, 8));
  const [fillValue, setFillValue] = useState('');
  const [isFocus, setIsFocus] = useState(false);

  useEffect(() => {
    console.log('radio-component');
  }, []);

  const contains = (array, obj) => {
    return array.some(item => item === obj);
  };

  const handleRadioChange = (option) => {
    if (fill_mode) {
      setFillValue('');
    }
    if (onChange) {
      onChange(option);
    }
  };

  const handleFocus = () => {
    const newValue = fillValue || '';
    if (onChange) {
      onChange(newValue);
    }
    setIsFocus(true);
  };

  const handleBlur = () => {
    setIsFocus(false);
  };

  const handleFillChange = (e) => {
    const newValue = e.target.value;
    setFillValue(newValue);
    if (fill_mode && isFocus && onChange) {
      onChange(newValue);
    }
  };

  useEffect(() => {
    const isOption = contains(options, value);
    if (value !== '' && isOption) {
      setFillValue('');
    }
  }, [value, options]);

  return (
    <div className="weui_cells_radio">
      {options.map((option, index) => (
        <label
          key={index}
          className="weui_cell weui_check_label"
          htmlFor={`radio_${uuid}_${index}`}
        >
          <div className="weui_cell_bd weui_cell_primary">
            <p>{option}</p>
          </div>
          <div className="weui_cell_ft">
            <input
              type="radio"
              className="weui_check"
              checked={value === option}
              onChange={() => handleRadioChange(option)}
              id={`radio_${uuid}_${index}`}
              value={option}
            />
            <span className="weui_icon_checked"></span>
          </div>
        </label>
      ))}
      
      {fill_mode && (
        <div className="weui_cell">
          <div className="weui_cell_hd">
            <label className="weui_label">{fill_label}</label>
          </div>
          <div className="weui_cell_bd weui_cell_primary">
            <input
              className="weui_input needsclick"
              type="text"
              value={fillValue}
              placeholder={fill_placeholder}
              onBlur={handleBlur}
              onFocus={handleFocus}
              onChange={handleFillChange}
            />
          </div>
          <div className="weui_cell_ft" style={{ display: value === '' && !isFocus ? 'block' : 'none' }}>
            <i className="weui_icon_warn"></i>
          </div>
        </div>
      )}
    </div>
  );
};

export default Radio;