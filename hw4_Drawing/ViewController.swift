//
//  ViewController.swift
//  hw4_Drawing
//
//  Created by CHIEH-TING HSU on 2025/12/2.
//

import UIKit

class ViewController: UIViewController {
    
    // imageview 400x400
    @IBOutlet weak var imageView: UIImageView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // 以iphone 17 pro去畫，

        // 設定背景圖片及透明度，比較好描線
        //imageView.image = UIImage(named: "snoopy")
        //imageView.alpha = 0.4
        
        imageView.backgroundColor = UIColor(red: 255/255, green: 160/255, blue: 22/255, alpha: 1.0)
        
        // Snoopy頭的外框
        let headPath = UIBezierPath()
        headPath.move(to: CGPoint(x: 165, y: 399))
        headPath.addQuadCurve(to: CGPoint(x: 175, y: 320), controlPoint: CGPoint(x: 190, y: 350))
        headPath.addQuadCurve(to: CGPoint(x: 22, y: 220),controlPoint: CGPoint(x: 15, y: 280))
        headPath.addQuadCurve(to: CGPoint(x: 150, y: 105), controlPoint: CGPoint(x: 25, y: 100))
        headPath.addQuadCurve(to: CGPoint(x: 205, y: 75), controlPoint: CGPoint(x: 180, y: 105))
        headPath.addQuadCurve(to: CGPoint(x: 355, y: 140), controlPoint: CGPoint(x: 300, y: 5))
        headPath.addCurve(to: CGPoint(x: 285, y: 295), controlPoint1: CGPoint(x: 420, y: 250), controlPoint2: CGPoint(x: 300, y: 380))
        headPath.addQuadCurve(to: CGPoint(x: 225, y: 399), controlPoint: CGPoint(x: 200, y: 300))

        // 左耳裡面那段最後畫，這樣整顆頭裡面才會是白色
        headPath.move(to: CGPoint(x: 285, y: 295))
        headPath.addQuadCurve(to: CGPoint(x: 315, y: 180), controlPoint: CGPoint(x: 280, y: 220))

        let headLayer = CAShapeLayer()
        headLayer.path = headPath.cgPath
        headLayer.fillColor = UIColor.white.cgColor
        headLayer.strokeColor = UIColor.black.cgColor
        headLayer.lineWidth = 5
        imageView.layer.addSublayer(headLayer)
        
        // Snoopy鼻子(橢圓)
        let nosePath = UIBezierPath(ovalIn: CGRect(x: 95, y: 180, width: 50, height: 35))
        
        let noseLayer = CAShapeLayer()
        noseLayer.path = nosePath.cgPath
        noseLayer.fillColor = UIColor.black.cgColor
        noseLayer.strokeColor = UIColor.black.cgColor
        noseLayer.lineWidth = 5
        imageView.layer.addSublayer(noseLayer)
        
        // 鼻子白色部分
        let noseWhitePath = UIBezierPath(ovalIn: CGRect(x: 110, y: 190, width: 15, height: 10))
        
        let noseWhiteLayer = CAShapeLayer()
        noseWhiteLayer.path = noseWhitePath.cgPath
        noseWhiteLayer.fillColor = UIColor.white.cgColor
        noseWhiteLayer.strokeColor = UIColor.black.cgColor
        noseWhiteLayer.lineWidth = 5
        
        // 設定bounds, position維持中心點位置
        let boundingBox = noseWhitePath.cgPath.boundingBox
        noseWhiteLayer.bounds = boundingBox
        noseWhiteLayer.position = CGPoint(x: boundingBox.midX, y: boundingBox.midY)
        
        // 逆時針旋轉20度
        noseWhiteLayer.setAffineTransform(CGAffineTransform(rotationAngle: -.pi / 180 * 20))
    
        imageView.layer.addSublayer(noseWhiteLayer)
        
        // Snoopy右耳
        let rightEarPath = UIBezierPath()
        rightEarPath.move(to: CGPoint(x: 125, y: 308))
        rightEarPath.addCurve(to: CGPoint(x: 145, y: 314), controlPoint1: CGPoint(x: 120, y: 330), controlPoint2: CGPoint(x: 146, y: 340))
        
        let rightEarLayer = CAShapeLayer()
        rightEarLayer.path = rightEarPath.cgPath
        rightEarLayer.fillColor = UIColor.white.cgColor
        rightEarLayer.strokeColor = UIColor.black.cgColor
        rightEarLayer.lineWidth = 5
        imageView.layer.addSublayer(rightEarLayer)
        
        // Snoopy 眼睛
        let rightEyePath = UIBezierPath()
        rightEyePath.move(to: CGPoint(x: 167, y: 167))
        rightEyePath.addQuadCurve(to: CGPoint(x: 199, y: 150), controlPoint: CGPoint(x: 173, y: 85))
        
        let rightEyeLayer = CAShapeLayer()
        rightEyeLayer.path = rightEyePath.cgPath
        rightEyeLayer.fillColor = UIColor.clear.cgColor
        rightEyeLayer.strokeColor = UIColor.black.cgColor
        rightEyeLayer.lineWidth = 5
        imageView.layer.addSublayer(rightEyeLayer)
        
        let leftEyePath = UIBezierPath()
        leftEyePath.move(to: CGPoint(x: 215, y: 155))
        leftEyePath.addQuadCurve(to: CGPoint(x: 245, y: 155), controlPoint: CGPoint(x: 225, y: 85))
        
        let leftEyeLayer = CAShapeLayer()
        leftEyeLayer.path = leftEyePath.cgPath
        leftEyeLayer.fillColor = UIColor.clear.cgColor
        leftEyeLayer.strokeColor = UIColor.black.cgColor
        leftEyeLayer.lineWidth = 5
        imageView.layer.addSublayer(leftEyeLayer)

        
        // 眼珠(圓形)
        let rightEyeBallPath = UIBezierPath(ovalIn: CGRect(x: 185, y: 145, width: 15, height: 22))
        
        let rightEyeBallLayer = CAShapeLayer()
        rightEyeBallLayer.path = rightEyeBallPath.cgPath
        rightEyeBallLayer.fillColor = UIColor.black.cgColor
        rightEyeBallLayer.strokeColor = UIColor.black.cgColor
        rightEyeBallLayer.lineWidth = 5
        imageView.layer.addSublayer(rightEyeBallLayer)
        
        let leftEyeBallPath = UIBezierPath(ovalIn: CGRect(x: 230, y: 145, width: 15, height: 22))
        
        let leftEyeBallLayer = CAShapeLayer()
        leftEyeBallLayer.path = leftEyeBallPath.cgPath
        leftEyeBallLayer.fillColor = UIColor.black.cgColor
        leftEyeBallLayer.strokeColor = UIColor.black.cgColor
        leftEyeBallLayer.lineWidth = 5
        imageView.layer.addSublayer(leftEyeBallLayer)
        
        // Snoopy項圈紅色部分
        let redCollarPath = UIBezierPath()
        redCollarPath.move(to: CGPoint(x: 183, y: 350))
        redCollarPath.addQuadCurve(to: CGPoint(x: 225, y: 360), controlPoint: CGPoint(x: 170, y: 345))
        redCollarPath.addQuadCurve(to: CGPoint(x: 178, y: 360), controlPoint: CGPoint(x: 210, y: 370))
        
        let redCollarLayer = CAShapeLayer()
        redCollarLayer.path = redCollarPath.cgPath
        redCollarLayer.fillColor = UIColor.red.cgColor
        redCollarLayer.strokeColor = UIColor.black.cgColor
        redCollarLayer.lineWidth = 5
        imageView.layer.addSublayer(redCollarLayer)
        
        // 項圈左邊那塊黑色的部分
        let blackCollarPath = UIBezierPath()
        blackCollarPath.move(to: CGPoint(x: 180, y: 350))
        blackCollarPath.addQuadCurve(to: CGPoint(x: 165, y: 358), controlPoint: CGPoint(x: 170, y: 350))
        blackCollarPath.addLine(to: CGPoint(x: 178, y: 360))
        blackCollarPath.close()
        
        let blackCollarLayer = CAShapeLayer()
        blackCollarLayer.path = blackCollarPath.cgPath
        blackCollarLayer.fillColor = UIColor.black.cgColor
        blackCollarLayer.strokeColor = UIColor.black.cgColor
        blackCollarLayer.lineWidth = 5
        imageView.layer.addSublayer(blackCollarLayer)
        
        // 左耳黑色部分
        let leftBlackEarPath = UIBezierPath()
        leftBlackEarPath.move(to: CGPoint(x: 334, y: 174))
        leftBlackEarPath.addCurve(to: CGPoint(x: 350, y: 167), controlPoint1: CGPoint(x: 210, y: 440), controlPoint2: CGPoint(x: 415, y: 240))
        
        let leftBlackEarLayer = CAShapeLayer()
        leftBlackEarLayer.path = leftBlackEarPath.cgPath
        leftBlackEarLayer.fillColor = UIColor.black.cgColor
        leftBlackEarLayer.strokeColor = UIColor.black.cgColor
        leftBlackEarLayer.lineWidth = 5
        imageView.layer.addSublayer(leftBlackEarLayer)
        
        // 右耳黑色部分
        let rightBlackEarPath = UIBezierPath()
        rightBlackEarPath.move(to: CGPoint(x: 134, y: 311))
        rightBlackEarPath.addQuadCurve(to: CGPoint(x: 141, y: 313), controlPoint: CGPoint(x: 130, y: 330))
        rightBlackEarPath.close()
        
        let rightBlackEarLayer = CAShapeLayer()
        rightBlackEarLayer.path = rightBlackEarPath.cgPath
        rightBlackEarLayer.fillColor = UIColor.black.cgColor
        rightBlackEarLayer.strokeColor = UIColor.black.cgColor
        rightBlackEarLayer.lineWidth = 5
        imageView.layer.addSublayer(rightBlackEarLayer)
    }
    
    // 旋轉時座標軸會跟著旋轉，所以當先水平翻轉，之後點往右轉時，圖片其實會向左轉
    // 因此用記錄角度及鏡像狀態的方式來重建transform
    var angle: CGFloat = 0
    var mirrorX = false     // 水平翻轉
    var mirrorY = false     // 垂直翻轉
    
    func rebuildTransform() {
        let sx: CGFloat = mirrorX ? -1 : 1
        let sy: CGFloat = mirrorY ? -1 : 1
        
        imageView.transform = CGAffineTransform.identity.scaledBy(x: sx, y: sy).rotated(by: angle)
    }
        
    
    @IBAction func turnRight(_ sender: Any) {
        if mirrorX != mirrorY {
            angle -= .pi / 2
        } else {
            angle += .pi / 2
        }
        // 使角度保持在 0 ~ 2π 之間
        angle = angle.truncatingRemainder(dividingBy: 2 * .pi)
        rebuildTransform()
    }
    
    @IBAction func turnLeft(_ sender: Any) {
        if mirrorX != mirrorY {
            angle += .pi / 2
        } else {
            angle -= .pi / 2
        }
        angle = angle.truncatingRemainder(dividingBy: 2 * .pi)
        rebuildTransform()
    }
    
    @IBAction func flipHorizontally(_ sender: Any) {
        mirrorX.toggle()
        rebuildTransform()
    }
    
    @IBAction func flipVertically(_ sender: Any) {
        mirrorY.toggle()
        rebuildTransform()
    }
    
}

#Preview {
    let storyboard = UIStoryboard(name: "Main", bundle: nil)
    return storyboard.instantiateInitialViewController()!
}
