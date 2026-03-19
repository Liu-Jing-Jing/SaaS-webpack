import React from 'react';

const Cell = ({ title, value, is_link = false, link, inline_desc, onClick }) => {
  const handleClick = () => {
    if (is_link && onClick) {
      onClick();
    }
  };

  if (is_link) {
    return (
      <div className="cell_wrapper">
        <a 
          className="weui_cell" 
          href="javascript:;" 
          onClick={handleClick}
        >
          <div className="weui_cell_bd weui_cell_primary">
            <p>{title}</p>
            {inline_desc && <InlineDesc>{inline_desc}</InlineDesc>}
          </div>
          <div className="weui_cell_ft with_arrow">{value}</div>
        </a>
      </div>
    );
  }

  return (
    <div className="cell_wrapper">
      <div className="weui_cell">
        <div className="weui_cell_bd weui_cell_primary">
          <p>{title}</p>
          <InlineDesc>{inline_desc}</InlineDesc>
        </div>
        <div className="weui_cell_ft">{value}</div>
      </div>
    </div>
  );
};

// InlineDesc component
const InlineDesc = ({ children }) => {
  return <span className="label_desc">{children}</span>;
};

export default Cell;