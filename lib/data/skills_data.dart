import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/skill_model.dart';

final List<SkillModel> appSkills = [
  // --- ATTACKER SKILLS ---
  SkillModel(
    id: 'att_shooting',
    title: 'Shooting Mastery',
    description: 'Learn to strike the ball with power and precision.',
    category: 'Attacker',
    icon: Icons.sports_soccer,
    iconColor: Colors.red,
    levels: [
      SkillLevel(
        levelNumber: 1,
        title: 'Basic Shooting',
        description: 'Fundamentals of striking.',
        videoIds: ['ShootingBasics1', 'ShootingBasics2', 'ShootingBasics3', 'ShootingBasics4', 'ShootingBasics5'],
      ),
      SkillLevel(
        levelNumber: 2,
        title: 'Power & Curve',
        description: 'Adding power and spin.',
        videoIds: ['PowerShot1', 'PowerShot2', 'CurveBall1', 'CurveBall2', 'Knuckleball1'],
      ),
      SkillLevel(
        levelNumber: 3,
        title: 'Finishing Under Pressure',
        description: 'Scoring in tight spaces.',
        videoIds: ['PressuredFinish1', 'Volleys1', 'Volleys2', 'ChipShot1', 'BicycleKick1'],
      ),
    ],
  ),
  SkillModel(
    id: 'att_dribbling',
    title: 'Dribbling Wizardry',
    description: 'Beat defenders with 1v1 moves.',
    category: 'Attacker',
    icon: Icons.directions_run,
    iconColor: Colors.red,
    levels: [
      SkillLevel(
         levelNumber: 1,
         title: 'Close Control',
         description: 'keeping the ball close.',
         videoIds: ['Dribble1', 'Dribble2', 'Dribble3', 'Dribble4', 'Dribble5'],
      ),
      SkillLevel(
         levelNumber: 2,
         title: 'Skill Moves',
         description: 'Step overs and feints.',
         videoIds: ['StepOver1', 'Scissors1', 'RonaldoChop1', 'Elastico1', 'SpinMove1'],
      ),
       SkillLevel(
         levelNumber: 3,
         title: 'Speed Dribbling',
         description: 'Dribbling at full sprint.',
         videoIds: ['SpeedDribble1', 'SpeedDribble2', 'Cuts1', 'Cuts2', 'MessiRun1'],
      ),
    ],
  ),

  // --- MIDFIELDER SKILLS ---
  SkillModel(
    id: 'mid_passing',
    title: 'Playmaker Passing',
    description: 'Dictate the game with your passing.',
    category: 'Midfielder',
    icon: Icons.sync_alt,
    iconColor: Colors.green,
    levels: [
      SkillLevel(
        levelNumber: 1,
        title: 'Short Passing',
        description: 'Accuracy and weight of pass.',
        videoIds: ['Pass1', 'Pass2', 'Pass3', 'Pass4', 'Pass5'],
      ),
      SkillLevel(
        levelNumber: 2,
        title: 'Long Balls',
        description: 'Switching play and through balls.',
        videoIds: ['LongBall1', 'LongBall2', 'CrossField1', 'ThroughBall1', 'ThroughBall2'],
      ),
      SkillLevel(
        levelNumber: 3,
        title: 'Vision & Awareness',
        description: 'Seeing the pass before receiving.',
        videoIds: ['Scanning1', 'Scanning2', 'OneTouch1', 'OneTouch2', 'NoLook1'],
      ),
    ],
  ),
   SkillModel(
    id: 'mid_control',
    title: 'Ball Control',
    description: 'Master your first touch.',
    category: 'Midfielder',
    icon: Icons.touch_app,
    iconColor: Colors.green,
    levels: [
      SkillLevel(
        levelNumber: 1,
        title: 'Static Control',
        description: 'Controlling ground passes.',
        videoIds: ['Control1', 'Control2', 'Control3', 'Control4', 'Control5'],
      ),
      SkillLevel(
        levelNumber: 2,
        title: 'Aerial Control',
        description: 'Controlling high balls.',
        videoIds: ['ChestControl1', 'ThighControl1', 'FootTrap1', 'Aerial1', 'Aerial2'],
      ),
      SkillLevel(
        levelNumber: 3,
        title: 'Directional First Touch',
        description: 'Setting up your next move.',
        videoIds: ['Turn1', 'Turn2', 'Turn3', 'SpaceTouch1', 'SpaceTouch2'],
      ),
    ],
  ),

  // --- DEFENDER SKILLS ---
  SkillModel(
    id: 'def_tackling',
    title: 'Tactical Tackling',
    description: 'Win the ball back cleanly.',
    category: 'Defender',
    icon: Icons.shield,
    iconColor: Colors.blue,
    levels: [
      SkillLevel(
        levelNumber: 1,
        title: 'Standing Tackle',
        description: 'Block tackling and jockeying.',
        videoIds: ['Jockey1', 'BlockTackle1', 'PokeTackle1', 'Stance1', 'Stance2'],
      ),
      SkillLevel(
        levelNumber: 2,
        title: 'Sliding Tackle',
        description: 'Timing and technique.',
        videoIds: ['Slide1', 'Slide2', 'Recovery1', 'Recovery2', 'EmergencyDef1'],
      ),
      SkillLevel(
        levelNumber: 3,
        title: 'Interceptions',
        description: 'Reading the game.',
        videoIds: ['ReadPass1', 'CutLane1', 'CutLane2', 'Anticipation1', 'Anticipation2'],
      ),
    ],
  ),

  // --- GOALKEEPER SKILLS ---
  SkillModel(
    id: 'gk_diving',
    title: 'Shot Stopping',
    description: 'Protect your net.',
    category: 'Goalkeeper',
    icon: Icons.sports_handball,
    iconColor: Colors.purple,
    levels: [
      SkillLevel(
        levelNumber: 1,
        title: 'Basic Handling',
        description: 'Catching and W shape.',
        videoIds: ['Catch1', 'Catch2', 'Scoop1', 'HighBall1', 'CupCatch1'],
      ),
      SkillLevel(
        levelNumber: 2,
        title: 'Diving Technique',
        description: 'Low and mid-height dives.',
        videoIds: ['LowDive1', 'LowDive2', 'MidDive1', 'MidDive2', 'PowerStep1'],
      ),
      SkillLevel(
        levelNumber: 3,
        title: 'Reflexes & 1v1',
        description: 'Reaction saves.',
        videoIds: ['Reflex1', 'Reflex2', 'SplitSave1', 'Smother1', 'DoubleSave1'],
      ),
    ],
  ),

  // --- ITALIAN DEFENDING BUNDLE ---
  SkillModel(id: 'it_def_1', title: 'Catenaccio Basics', description: 'The chain defense system.', category: 'Italian Defending', icon: Icons.lock, iconColor: Colors.blue, levels: [SkillLevel(levelNumber: 1, title: 'Positioning', description: 'Zone marking.', videoIds: ['ItDef1']), SkillLevel(levelNumber: 2, title: 'Shift', description: 'Unit movement.', videoIds: ['ItDef2']), SkillLevel(levelNumber: 3, title: 'Lockdown', description: 'Pressing trap.', videoIds: ['ItDef3'])]),
  SkillModel(id: 'it_def_2', title: 'Tactical Fouls', description: 'Stopping counter attacks.', category: 'Italian Defending', icon: Icons.warning, iconColor: Colors.blue, levels: [SkillLevel(levelNumber: 1, title: 'Timing', description: 'When to foul.', videoIds: ['Foul1']), SkillLevel(levelNumber: 2, title: 'Discretion', description: 'Avoiding cards.', videoIds: ['Foul2']), SkillLevel(levelNumber: 3, title: 'Dark Arts', description: 'Mental games.', videoIds: ['Foul3'])]),
  SkillModel(id: 'it_def_3', title: 'Man Marking', description: 'Shadow your opponent.', category: 'Italian Defending', icon: Icons.person_search, iconColor: Colors.blue, levels: [SkillLevel(levelNumber: 1, title: 'Tight', description: 'Touch tight.', videoIds: ['Mark1']), SkillLevel(levelNumber: 2, title: 'Denial', description: 'Prevent turns.', videoIds: ['Mark2']), SkillLevel(levelNumber: 3, title: 'Erasure', description: 'Remove from game.', videoIds: ['Mark3'])]),
  SkillModel(id: 'it_def_4', title: 'Low Block', description: 'Defending deep.', category: 'Italian Defending', icon: Icons.shield, iconColor: Colors.blue, levels: [SkillLevel(levelNumber: 1, title: 'Shape', description: 'Compactness.', videoIds: ['Low1']), SkillLevel(levelNumber: 2, title: 'Patience', description: 'Waiting for error.', videoIds: ['Low2']), SkillLevel(levelNumber: 3, title: 'Counter', description: 'Springing out.', videoIds: ['Low3'])]),
  SkillModel(id: 'it_def_5', title: 'Aerial Dominance', description: 'Clearing crosses.', category: 'Italian Defending', icon: Icons.flight, iconColor: Colors.blue, levels: [SkillLevel(levelNumber: 1, title: 'Heading', description: 'Power header.', videoIds: ['Head1']), SkillLevel(levelNumber: 2, title: 'Reading', description: 'Flight path.', videoIds: ['Head2']), SkillLevel(levelNumber: 3, title: 'Interaction', description: 'Using body.', videoIds: ['Head3'])]),

  // --- MIDFIELD MAESTRO BUNDLE ---
  SkillModel(id: 'mm_1', title: 'Xavi Turn', description: '360 vision turns.', category: 'Midfield Maestro', icon: Icons.threesixty, iconColor: Colors.deepPurple, levels: [SkillLevel(levelNumber: 1, title: 'Basics', description: 'Body shape.', videoIds: ['TurnA1'])]),
  SkillModel(id: 'mm_2', title: 'La Pausa', description: 'Slowing the game down.', category: 'Midfield Maestro', icon: Icons.timer, iconColor: Colors.deepPurple, levels: [SkillLevel(levelNumber: 1, title: 'Wait', description: 'Luring pressure.', videoIds: ['Pausa1'])]),
  SkillModel(id: 'mm_3', title: 'Weighted Pass', description: 'Perfect assist weight.', category: 'Midfield Maestro', icon: Icons.monitor_weight, iconColor: Colors.deepPurple, levels: [SkillLevel(levelNumber: 1, title: 'Soft', description: 'Space pass.', videoIds: ['Weight1'])]),
  SkillModel(id: 'mm_4', title: 'Gegenpress', description: 'Win ball high.', category: 'Midfield Maestro', icon: Icons.compress, iconColor: Colors.deepPurple, levels: [SkillLevel(levelNumber: 1, title: 'Trigger', description: 'When to press.', videoIds: ['Press1'])]),
  SkillModel(id: 'mm_5', title: 'Triangles', description: 'Passing options.', category: 'Midfield Maestro', icon: Icons.change_history, iconColor: Colors.deepPurple, levels: [SkillLevel(levelNumber: 1, title: 'Support', description: 'Creating angles.', videoIds: ['Tri1'])]),

  // --- SNIPER SHOOTER BUNDLE ---
  SkillModel(id: 'sn_1', title: 'Top Bin', description: 'Accuracy training.', category: 'Sniper Shooter', icon: Icons.gps_fixed, iconColor: Colors.red, levels: [SkillLevel(levelNumber: 1, title: 'Placement', description: 'Inside foot.', videoIds: ['Bin1'])]),
  SkillModel(id: 'sn_2', title: 'Knuckleball', description: 'Unpredictable shots.', category: 'Sniper Shooter', icon: Icons.circle_outlined, iconColor: Colors.red, levels: [SkillLevel(levelNumber: 1, title: 'Strike', description: 'Laces technique.', videoIds: ['Knuck1'])]),
  SkillModel(id: 'sn_3', title: 'First Time', description: 'Shooting without control.', category: 'Sniper Shooter', icon: Icons.flash_on, iconColor: Colors.red, levels: [SkillLevel(levelNumber: 1, title: 'Reaction', description: 'Snap shot.', videoIds: ['Snap1'])]),
  SkillModel(id: 'sn_4', title: 'Long Range', description: 'Shooting from 30 yards.', category: 'Sniper Shooter', icon: Icons.landscape, iconColor: Colors.red, levels: [SkillLevel(levelNumber: 1, title: 'Power', description: 'Drive through.', videoIds: ['Long1'])]),
  SkillModel(id: 'sn_5', title: 'Weak Foot', description: 'Double your threat.', category: 'Sniper Shooter', icon: Icons.people, iconColor: Colors.red, levels: [SkillLevel(levelNumber: 1, title: 'Balance', description: 'Non-dom leg.', videoIds: ['Weak1'])]),

  // --- RAPID WINGER BUNDLE ---
  SkillModel(id: 'rw_1', title: 'Explosive Start', description: 'First 5 yards.', category: 'Rapid Winger', icon: Icons.speed, iconColor: Colors.amber, levels: [SkillLevel(levelNumber: 1, title: 'Drive', description: 'Reaction.', videoIds: ['Exp1'])]),
  SkillModel(id: 'rw_2', title: 'Cut Inside', description: 'Robben move.', category: 'Rapid Winger', icon: Icons.subdirectory_arrow_left, iconColor: Colors.amber, levels: [SkillLevel(levelNumber: 1, title: 'Shift', description: 'Drop shoulder.', videoIds: ['Cut1'])]),
  SkillModel(id: 'rw_3', title: 'Crossing', description: 'Finding the striker.', category: 'Rapid Winger', icon: Icons.send, iconColor: Colors.amber, levels: [SkillLevel(levelNumber: 1, title: 'Whip', description: 'Curled cross.', videoIds: ['Cross1'])]),
  SkillModel(id: 'rw_4', title: 'Sole Roll', description: 'Futsal skill.', category: 'Rapid Winger', icon: Icons.toll, iconColor: Colors.amber, levels: [SkillLevel(levelNumber: 1, title: 'Roll', description: 'Control.', videoIds: ['Roll1'])]),
  SkillModel(id: 'rw_5', title: 'Stop & Go', description: 'Deception.', category: 'Rapid Winger', icon: Icons.stop_circle, iconColor: Colors.amber, levels: [SkillLevel(levelNumber: 1, title: 'Tempo', description: 'Change pace.', videoIds: ['Stop1'])]),

  // --- BALL ARTIST BUNDLE ---
  SkillModel(id: 'ba_1', title: 'Around World', description: 'Freestyle basics.', category: 'Ball Artist', icon: Icons.public, iconColor: Colors.green, levels: [SkillLevel(levelNumber: 1, title: 'Juggle', description: 'Keep up.', videoIds: ['ATW1'])]),
  SkillModel(id: 'ba_2', title: 'Elastico', description: 'Flip flap.', category: 'Ball Artist', icon: Icons.waves, iconColor: Colors.green, levels: [SkillLevel(levelNumber: 1, title: 'Flex', description: 'Ankle movement.', videoIds: ['Ela1'])]),
  SkillModel(id: 'ba_3', title: 'Rainbow', description: 'Showboating.', category: 'Ball Artist', icon: Icons.looks, iconColor: Colors.green, levels: [SkillLevel(levelNumber: 1, title: 'Flick', description: 'Heel flick.', videoIds: ['Rain1'])]),
  SkillModel(id: 'ba_4', title: 'Panna', description: 'Nutmegs.', category: 'Ball Artist', icon: Icons.circle, iconColor: Colors.green, levels: [SkillLevel(levelNumber: 1, title: 'Bait', description: 'Open legs.', videoIds: ['Pan1'])]),
  SkillModel(id: 'ba_5', title: 'Sombrero', description: 'Flick over head.', category: 'Ball Artist', icon: Icons.flare, iconColor: Colors.green, levels: [SkillLevel(levelNumber: 1, title: 'Lift', description: 'High ball.', videoIds: ['Som1'])]),

  // --- GOALKEEPER FORTRESS BUNDLE ---
  SkillModel(id: 'gk_1', title: 'Penalty Save', description: 'Reading the kick.', category: 'Goalkeeper Fortress', icon: Icons.crop_square, iconColor: Colors.brown, levels: [SkillLevel(levelNumber: 1, title: 'Dive', description: 'Power step.', videoIds: ['Pen1'])]),
  SkillModel(id: 'gk_2', title: 'Distrubution', description: 'Counter attack.', category: 'Goalkeeper Fortress', icon: Icons.send_and_archive, iconColor: Colors.brown, levels: [SkillLevel(levelNumber: 1, title: 'Throw', description: 'Long throw.', videoIds: ['Dis1'])]),
  SkillModel(id: 'gk_3', title: 'Cross Claim', description: 'Own the box.', category: 'Goalkeeper Fortress', icon: Icons.accessibility, iconColor: Colors.brown, levels: [SkillLevel(levelNumber: 1, title: 'Jump', description: 'High point.', videoIds: ['Cla1'])]),
  SkillModel(id: 'gk_4', title: 'Sweeper Keeper', description: 'Rushing out.', category: 'Goalkeeper Fortress', icon: Icons.run_circle, iconColor: Colors.brown, levels: [SkillLevel(levelNumber: 1, title: 'Timing', description: 'Clearance.', videoIds: ['Swp1'])]),
  SkillModel(id: 'gk_5', title: 'Communication', description: 'Organize defense.', category: 'Goalkeeper Fortress', icon: Icons.mic, iconColor: Colors.brown, levels: [SkillLevel(levelNumber: 1, title: 'Shout', description: 'Command.', videoIds: ['Com1'])]),
];
