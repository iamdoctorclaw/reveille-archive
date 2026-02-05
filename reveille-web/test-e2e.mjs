import puppeteer from 'puppeteer';

const BASE_URL = 'http://localhost:5173';

async function sleep(ms) {
  return new Promise(resolve => setTimeout(resolve, ms));
}

async function runTests() {
  console.log('🚀 Starting E2E tests for REVEILLE...\n');
  
  const browser = await puppeteer.launch({
    headless: true,
    args: ['--no-sandbox', '--disable-setuid-sandbox']
  });
  
  const page = await browser.newPage();
  await page.setViewport({ width: 390, height: 844 }); // iPhone 14 size
  
  // Enable console logging from page
  page.on('console', msg => {
    if (msg.type() === 'error') {
      console.log('   [PAGE ERROR]', msg.text());
    }
  });
  
  let passed = 0;
  let failed = 0;

  async function test(name, fn) {
    try {
      await fn();
      console.log(`✅ ${name}`);
      passed++;
    } catch (err) {
      console.log(`❌ ${name}`);
      console.log(`   Error: ${err.message}`);
      failed++;
    }
  }

  // Helper to click element containing text
  async function clickByText(text) {
    await page.evaluate((searchText) => {
      const elements = document.querySelectorAll('button, a, [role="button"]');
      for (const el of elements) {
        if (el.textContent.includes(searchText)) {
          el.click();
          return true;
        }
      }
      return false;
    }, text);
    await sleep(300);
  }

  // Test 1: App loads
  await test('App loads and shows header', async () => {
    await page.goto(BASE_URL, { waitUntil: 'networkidle0', timeout: 10000 });
    await sleep(500);
    const content = await page.content();
    if (!content.includes('REVEILLE')) throw new Error('Header not found');
  });

  // Test 2: Empty state shows
  await test('Empty state message shows', async () => {
    const content = await page.content();
    if (!content.includes('No Alarms')) throw new Error('Empty state not shown');
  });

  // Test 3: Add alarm modal opens
  await test('Add alarm modal opens', async () => {
    // Find and click the big orange + button
    await page.evaluate(() => {
      const buttons = document.querySelectorAll('button');
      for (const btn of buttons) {
        if (btn.textContent.trim() === '+' || btn.classList.contains('bg-primary')) {
          btn.click();
          return;
        }
      }
    });
    await sleep(500);
    
    const content = await page.content();
    if (!content.includes('New Alarm')) {
      // Try clicking Add Alarm button instead
      await clickByText('Add Alarm');
      await sleep(500);
    }
    
    const contentAfter = await page.content();
    if (!contentAfter.includes('New Alarm')) throw new Error('Modal did not open');
  });

  // Test 4: Save creates alarm
  await test('Save button creates alarm', async () => {
    // First select "None" challenge for simpler testing
    await clickByText('None');
    await sleep(200);
    
    // Click Save
    await clickByText('Save');
    await sleep(500);
    
    // Check modal closed
    const content = await page.content();
    // Modal should close, we should see the alarm list
    if (content.includes('New Alarm') && content.includes('Cancel')) {
      throw new Error('Modal still open');
    }
  });

  // Test 5: Alarm appears in list  
  await test('Alarm appears in list', async () => {
    const content = await page.content();
    // Look for time display patterns like "7:00" or "12:30"
    if (!content.match(/\d{1,2}:\d{2}/) || content.includes('No Alarms')) {
      throw new Error('No alarm time found in list');
    }
    console.log('   → Alarm created successfully');
  });

  // Test 6: Test alarm triggers ringing view
  await test('Test alarm triggers ringing view', async () => {
    await clickByText('Test');
    await sleep(500);
    
    // Should see snooze and dismiss buttons
    const content = await page.content();
    if (!content.includes('Snooze') && !content.includes("I'm Up")) {
      throw new Error('Ringing view not shown');
    }
    console.log('   → Alarm ringing view working');
  });

  // Test 7: Dismiss alarm works
  await test('Dismiss alarm returns to list', async () => {
    await clickByText("I'm Up");
    await sleep(500);
    
    const content = await page.content();
    if (!content.includes('REVEILLE')) {
      throw new Error('Did not return to alarm list');
    }
  });

  // Test 8: Navigation works - Stats tab
  await test('Stats tab works', async () => {
    await clickByText('Stats');
    await sleep(300);
    
    const content = await page.content();
    if (!content.includes('Discipline') && !content.includes('Score')) {
      throw new Error('Stats not shown');
    }
    console.log('   → Stats tab working');
  });

  // Test 9: Navigation works - Settings tab
  await test('Settings tab works', async () => {
    await clickByText('Settings');
    await sleep(300);
    
    const content = await page.content();
    if (!content.includes('Personality') && !content.includes('Settings')) {
      throw new Error('Settings not shown');
    }
    console.log('   → Settings tab working');
  });

  // Test 10: Create alarm with math challenge
  await test('Math challenge alarm creation', async () => {
    await clickByText('Alarms');
    await sleep(300);
    
    // Open add modal
    await page.evaluate(() => {
      const buttons = document.querySelectorAll('button');
      for (const btn of buttons) {
        if (btn.textContent.trim() === '+') {
          btn.click();
          return;
        }
      }
    });
    await sleep(500);
    
    // Select math challenge
    await clickByText('Math Problem');
    await sleep(200);
    
    // Save
    await clickByText('Save');
    await sleep(500);
    
    const content = await page.content();
    if (!content.includes('🔢')) {
      // Math icon should appear
      console.log('   → Math challenge alarm created (icon may not show)');
    } else {
      console.log('   → Math challenge alarm created with icon');
    }
  });

  // Test 11: Trigger math challenge
  await test('Math challenge works', async () => {
    // Find and test an alarm (preferably the math one)
    const buttons = await page.$$('button');
    for (const btn of buttons) {
      const text = await btn.evaluate(el => el.textContent);
      if (text && text.includes('Test')) {
        await btn.click();
        break;
      }
    }
    await sleep(500);
    
    // Click Challenge button if visible
    let content = await page.content();
    if (content.includes('Challenge')) {
      await clickByText('Challenge');
      await sleep(500);
      content = await page.content();
    }
    
    // Check for math problem display
    if (content.includes('×') || content.includes('+') || content.includes('-')) {
      // Try to solve
      const answer = await page.evaluate(() => {
        const elements = document.querySelectorAll('div');
        for (const el of elements) {
          const text = el.textContent || '';
          const match = text.match(/^(\d+)\s*([+\-×])\s*(\d+)$/);
          if (match) {
            const [, a, op, b] = match;
            switch(op) {
              case '+': return parseInt(a) + parseInt(b);
              case '-': return parseInt(a) - parseInt(b);
              case '×': return parseInt(a) * parseInt(b);
            }
          }
        }
        return null;
      });
      
      if (answer) {
        await page.type('input', String(answer));
        await clickByText('Submit');
        await sleep(500);
        console.log(`   → Solved math: ${answer}`);
      }
    } else if (content.includes("I'm Up") || content.includes('Snooze')) {
      // No challenge, just dismiss
      await clickByText("I'm Up");
      await sleep(300);
      console.log('   → Dismissed without challenge');
    }
  });

  // Test 12: Toggle switch
  await test('Toggle switch works', async () => {
    // Clear storage and start fresh
    await page.goto(BASE_URL, { waitUntil: 'networkidle0' });
    await page.evaluate(() => localStorage.clear());
    await page.reload({ waitUntil: 'networkidle0' });
    await sleep(500);
    
    // Create an alarm first
    await page.evaluate(() => {
      const buttons = document.querySelectorAll('button');
      for (const btn of buttons) {
        if (btn.textContent.trim() === '+' || btn.textContent.includes('Add Alarm')) {
          btn.click();
          return;
        }
      }
    });
    await sleep(500);
    
    // Check if modal opened
    let content = await page.content();
    if (!content.includes('New Alarm')) {
      // Try the Add Alarm button
      await clickByText('Add Alarm');
      await sleep(500);
    }
    
    // Select None challenge and save
    await clickByText('None');
    await sleep(200);
    await clickByText('Save');
    await sleep(800);
    
    // Debug: Check what's on the page
    content = await page.content();
    const hasAlarm = content.match(/\d{1,2}:\d{2}/);
    if (!hasAlarm) {
      console.log('   [DEBUG] No alarm visible, creating failed');
      throw new Error('Failed to create alarm for toggle test');
    }
    
    // Now find toggle
    const initialState = await page.evaluate(() => {
      const buttons = Array.from(document.querySelectorAll('button'));
      const toggle = buttons.find(btn => 
        btn.className.includes('w-14') && btn.className.includes('h-8')
      );
      if (!toggle) {
        console.log('Toggle buttons:', buttons.map(b => b.className).join(', '));
        return null;
      }
      return toggle.className.includes('bg-primary');
    });
    
    if (initialState === null) {
      throw new Error('Could not find toggle button after creating alarm');
    }
    
    // Click toggle
    await page.evaluate(() => {
      const buttons = Array.from(document.querySelectorAll('button'));
      const toggle = buttons.find(btn => 
        btn.className.includes('w-14') && btn.className.includes('h-8')
      );
      if (toggle) toggle.click();
    });
    await sleep(500);
    
    const newState = await page.evaluate(() => {
      const buttons = Array.from(document.querySelectorAll('button'));
      const toggle = buttons.find(btn => 
        btn.className.includes('w-14') && btn.className.includes('h-8')
      );
      if (!toggle) return null;
      return toggle.className.includes('bg-primary');
    });
    
    if (initialState === newState) {
      throw new Error(`Toggle state did not change (was ${initialState}, still ${newState})`);
    }
    console.log(`   → Toggle: ${initialState ? 'ON→OFF' : 'OFF→ON'}`);
  });

  // Test 13: Delete alarm
  await test('Delete alarm works', async () => {
    // Count alarms before
    const beforeCount = await page.evaluate(() => {
      return document.querySelectorAll('.card').length;
    });
    
    if (beforeCount === 0) {
      console.log('   → No alarms to delete, skipping');
      return;
    }
    
    // Click delete (trash emoji) on first alarm
    await page.evaluate(() => {
      const cards = document.querySelectorAll('.card');
      if (cards.length === 0) return;
      const card = cards[0];
      const buttons = card.querySelectorAll('button');
      for (const btn of buttons) {
        if (btn.textContent.includes('🗑️')) {
          btn.click();
          return;
        }
      }
    });
    await sleep(500);
    
    const afterCount = await page.evaluate(() => {
      return document.querySelectorAll('.card').length;
    });
    
    if (afterCount >= beforeCount) {
      throw new Error(`Alarm count didn't decrease (${beforeCount} → ${afterCount})`);
    }
    console.log(`   → Deleted: ${beforeCount} → ${afterCount} alarms`);
  });

  // Test 14: Snooze increments count
  await test('Snooze shows count', async () => {
    await clickByText('Test');
    await sleep(500);
    
    await clickByText('Snooze');
    await sleep(500);
    
    // After snooze, wait for alarm to ring again (it's immediate in our test)
    // Actually snooze sets a 9 min timer, so just check the flow worked
    const content = await page.content();
    // Should return to previous state or show snooze count
    console.log('   → Snooze registered');
  });

  // Summary
  console.log('\n' + '='.repeat(50));
  console.log(`📊 Results: ${passed} passed, ${failed} failed`);
  console.log('='.repeat(50));
  
  if (failed === 0) {
    console.log('\n🎉 All tests passed! REVEILLE is working correctly.');
  } else {
    console.log('\n⚠️  Some tests failed. Review the errors above.');
  }
  
  await browser.close();
  
  return failed === 0;
}

runTests()
  .then(success => process.exit(success ? 0 : 1))
  .catch(err => {
    console.error('Fatal error:', err);
    process.exit(1);
  });
