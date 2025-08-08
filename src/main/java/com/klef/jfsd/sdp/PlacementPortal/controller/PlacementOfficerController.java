package com.klef.jfsd.sdp.PlacementPortal.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import com.klef.jfsd.sdp.PlacementPortal.model.Admin;
import com.klef.jfsd.sdp.PlacementPortal.model.PlacementOfficer;
import com.klef.jfsd.sdp.PlacementPortal.service.PlacementOfficerService;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

@Controller
public class PlacementOfficerController {

    @Autowired
    private PlacementOfficerService placementOfficerService;

    @GetMapping("pohome")
    public ModelAndView poHome() {
        ModelAndView mv = new ModelAndView();
        mv.setViewName("pohome");
        return mv;
    }

    @GetMapping("poreg")
    public ModelAndView poReg() {
        ModelAndView mv = new ModelAndView();
        mv.setViewName("poreg");
        return mv;
    }

    @PostMapping("insertpo")
    public ModelAndView insertPO(HttpServletRequest request) {
        String name = request.getParameter("poname");
        String email = request.getParameter("poemail");
        String phone = request.getParameter("pophone");
        String department = request.getParameter("podepartment");
        String password = request.getParameter("popwd");

        PlacementOfficer po = new PlacementOfficer();
        po.setName(name);
        po.setEmail(email);
        po.setPhone(phone);
        po.setDepartment(department);
        po.setPassword(password);

        String msg = placementOfficerService.poRegistration(po);

        ModelAndView mv = new ModelAndView("regsuccess");
        mv.addObject("message", msg);
        return mv;
    }

    @GetMapping("pologin")
    public ModelAndView poLogin() {
        ModelAndView mv = new ModelAndView();
        mv.setViewName("login");
        return mv;
    }

    @PostMapping("checkpologin")
    public ModelAndView checkPOLogin(HttpServletRequest request) {
        ModelAndView mv = new ModelAndView();
        String email = request.getParameter("poemail");
        String pwd = request.getParameter("popwd");

        PlacementOfficer po = placementOfficerService.checkPOLogin(email, pwd);

        if (po != null) {
            HttpSession session = request.getSession();
            session.setAttribute("placementOfficer", po);
            mv.setViewName("pohome");
        } else {
            mv.setViewName("pologinfail");
            mv.addObject("message", "Login Failed");
        }
        return mv;
    }

    @GetMapping("pologout")
    public ModelAndView poLogout(HttpServletRequest request) {
        HttpSession session = request.getSession();
        session.removeAttribute("placementOfficer");

        ModelAndView mv = new ModelAndView();
        mv.setViewName("login");
        return mv;
    }

    @GetMapping("poprofile")
    public ModelAndView poProfile(HttpServletRequest request) {
        HttpSession session = request.getSession();
        PlacementOfficer po = (PlacementOfficer) session.getAttribute("po");

        ModelAndView mv = new ModelAndView();
        if (po != null) {
            mv.addObject("po", po);
            mv.setViewName("poprofile");
        } else {
            mv.setViewName("login");
        }
        return mv;
    }

    @GetMapping("poupdate")
    public ModelAndView poUpdate(HttpServletRequest request) {
        HttpSession session = request.getSession();
        PlacementOfficer po = (PlacementOfficer) session.getAttribute("po");

        ModelAndView mv = new ModelAndView();
        if (po != null) {
            mv.addObject("po", po);
            mv.setViewName("poupdate");
        } else {
            mv.setViewName("login");
        }
        return mv;
    }
    
    @GetMapping("updateplao")
    public ModelAndView updateplao()
    {
       ModelAndView mv= new ModelAndView();
       mv.setViewName("updateplao");
       return mv;
    }

    @PostMapping("updatepo")
    public ModelAndView updatePO(HttpServletRequest request) {
        int id = Integer.parseInt(request.getParameter("poid"));
        String name = request.getParameter("poname");
        String email = request.getParameter("poemail");
        String phone = request.getParameter("pophone");
        String department = request.getParameter("podepartment");
        String password = request.getParameter("popwd");

        PlacementOfficer po = new PlacementOfficer();
        po.setId(id);
        po.setName(name);
        po.setEmail(email);
        po.setPhone(phone);
        po.setDepartment(department);
        po.setPassword(password);

        String msg = placementOfficerService.updatepo(po);

        ModelAndView mv = new ModelAndView("posessionexpiry");
        mv.addObject("message", msg);
        return mv;
    }
    @GetMapping("posessionfail")
    public ModelAndView posessionfail()
    {
       ModelAndView mv= new ModelAndView();
       mv.setViewName("posessionfail");
       return mv;
    }
    
    @GetMapping("viewpobyid")
    public ModelAndView viewPOById(HttpServletRequest request) {
        ModelAndView mv = new ModelAndView("viewpobyid");
        
        HttpSession session = request.getSession();
        Admin sessionAdmin = (Admin) session.getAttribute("admin");
        
        if (sessionAdmin == null) {
            mv.setViewName("adminsessionfail");
            return mv;
        }

        mv.addObject("sessionAdmin", sessionAdmin); 
        return mv;
    }

    @PostMapping("viewpobyid")
    public ModelAndView viewPlacementOfficerById(@RequestParam("poid") int poid, HttpServletRequest request) {
        ModelAndView mv = new ModelAndView("viewpobyid");

        HttpSession session = request.getSession();
        Admin sessionAdmin = (Admin) session.getAttribute("admin");

        if (sessionAdmin == null) {
            mv.setViewName("adminsessionfail");
            return mv;
        }

        PlacementOfficer po = placementOfficerService.findpoById(poid); 

        if (po != null) {
            mv.addObject("po", po);
        } else {
            mv.addObject("error", "No Placement Officer found with ID: " + poid);
        }

        return mv;
    }

    
    
}
