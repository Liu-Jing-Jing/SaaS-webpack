import React, { useState, useEffect } from 'react';
import GroupTitle from './Group-title';

const Textarea = ({ title, show_counter = true, max, value = '', placeholder = '', onChange }) => {
  const [internalValue, setInternalValue] = useState(value);

  useEffect(() => {
    setInternalValue(value);
  }, [value]);

  const handleChange = (e) => {
    let newValue = e.target.value;
    
    // Apply max length constraint
    if (max && newValue.length > max) {
      newValue = newValue.slice(0, max);
    }
    
    setInternalValue(newValue);
    if (onChange) {
      onChange(newValue);
    }
  };

  const count = internalValue.length;

  return (
    <div className="textarea_wrapper">
      <GroupTitle>{title}</GroupTitle>
      <div className="weui_cells weui_cells_form">
        <div className="weui_cell">
          <div className="weui_cell_bd weui_cell_primary">
            <textarea
              className="weui_textarea"
              placeholder={placeholder}
              rows="3"
              value={internalValue}
              onChange={handleChange}
            />
            {show_counter && max && (
              <div className="weui_textarea_counter">
                <span>{count}</span>/{max}
              </div>
            )}
          </div>
        </div>
      </div>
    </div>
  );
};

export default Textarea;