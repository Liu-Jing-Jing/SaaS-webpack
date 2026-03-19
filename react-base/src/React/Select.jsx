import React, { useState, useEffect } from 'react';

const Select = ({ title, options, placeholder, selected, readonly = false, value, onChange }) => {
  const [internalValue, setInternalValue] = useState(value || selected || '');

  useEffect(() => {
    setInternalValue(value || selected || '');
  }, [value, selected]);

  const handleChange = (e) => {
    const newValue = e.target.value;
    setInternalValue(newValue);
    if (onChange) {
      onChange(newValue);
    }
  };

  const getSelectedText = () => {
    const option = options.find(opt => opt.value === internalValue);
    return option ? option.text : '';
  };

  return (
    <div className="select_wrapper">
      <div className={`weui_cell ${title ? 'weui_select_after' : ''} ${!readonly ? 'weui_cell_select' : ''}`}>
        {title && (
          <div className={`weui_cell_hd ${readonly ? 'weui_cell_primary' : ''}`}>
            {title}
          </div>
        )}
        
        {!readonly ? (
          <div className="weui_cell_bd weui_cell_primary">
            <select 
              className="weui_select" 
              name="select1" 
              value={internalValue}
              onChange={handleChange}
            >
              {placeholder && (
                <option value="" disabled={!internalValue}>
                  {placeholder}
                </option>
              )}
              {options.map((option, index) => (
                <option 
                  key={index} 
                  value={option.value}
                  selected={internalValue === option.value}
                >
                  {option.text}
                </option>
              ))}
            </select>
          </div>
        ) : (
          <div className="weui_cell_ft">
            {getSelectedText()}
          </div>
        )}
      </div>
    </div>
  );
};

export default Select;