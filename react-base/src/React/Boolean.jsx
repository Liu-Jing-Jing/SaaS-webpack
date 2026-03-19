import React from 'react';

const Boolean = ({ title, disabled = false, value, onChange, inline_desc }) => {
  const handleChange = (e) => {
    if (onChange) {
      onChange(e.target.checked);
    }
  };

  return (
    <div className="weui_cell weui_cell_switch">
      <div className="weui_cell_hd weui_cell_primary">
        <label className="weui_label" style={{ width: `${title.length + 1}em` }}>
          {title}
        </label>
        {inline_desc && <span className="label_desc">{inline_desc}</span>}
      </div>
      <div className="weui_cell_ft">
        <input
          className="weui_switch"
          type="checkbox"
          disabled={disabled}
          checked={value}
          onChange={handleChange}
        />
      </div>
    </div>
  );
};

export default Boolean;