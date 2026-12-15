Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329072;
	b=x2EBf1skausZBGewfD3J7SLNwp+R7SpH3JJNmOcaXmdK03bAb2A2D5VFipFQb4L5qjkE
	 cySvf1O54J2QQnTreSq2zpeqHUk9PZGHwMDTAgzPj1vzv4MSGaTW3ZqnesV19T/MEb9Kz
	 Vww/qhYDgGPn3rQ4V2DoKOtmiKRrP5s71uWbbKUVD3WQgqeqAPMEZpEYBMbuWf/I0jaQE
	 eWyqE8rnEyLxit8oTKQAeSHiJuf9InjhsqQt8P/ounLvpjlTRkrBfArVikD69CdJT2JI1
	 uR5UTdIt8hAn7IS2aZJnTspfaARa+JKVpcBKGjw2MdLYSa69alBDdfDMKJLKGfxwxiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329072;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cLj8fbnquegxVC/WI2OEjkE8VSjBoLZiuDky9fADwqc=;
	b=yW36Fjob04OeEMUdfLvfWw+n2gAZFZVg+NKugUhRL3JqQTn0l/HhqjqgW0RMsB9lWy6S
	 Xob9zJE1/R67GjTTeLWDPY9fSUTAz8AxHygO6sdanmnNeUrIa+8AgIOeMbOv/wpgxrsO2
	 VCeEMhKpixDOzC6EqgqtLwfr5qxZZpBhrRxBBzqSqKyQaTq6A+sgwS7CTWQ2B+dG2nqEn
	 56jm1GpPAli3UBH3x4p8ifQoDtO6Kq7esNPBV2c+M84c+U0JwSyy5LkKSYaOKd3HqGVQe
	 6CQmxUdxGlnhG3n77DEcKsmLzbdbbeDUJDeGhYYf0Yffa8TI1ANfldrMlMq963HFOig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TIuJuUWY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jZQVUVUj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF5DA606A33D
	for <linux-efi@vger.kernel.org>; Tue, 15 Dec 2026 10:04:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF5DA606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TIuJuUWY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jZQVUVUj
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF4twqh1465490
	for <linux-efi@vger.kernel.org>; Tue, 15 Dec 2026 10:04:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=cLj8fbnquegxVC/WI2OEjk
	E8VSjBoLZiuDky9fADwqc=; b=TIuJuUWYdObiHPPtKTbCQPjmJAGjykHjNBCJ9Z
	UfCo/KyqBiAcjIlGDrX5DbS0NGyhIc04JSyVAa25lBoVDzjKw008AtuYAU1NUJKZ
	1hzlUEdjM9VIQD/bg0mhzoSXS7p/ntsi8uhjAFYxC9pmfnP63WmWsyZsbF9g6RJ4
	n14EjA7GSAVY9gOE8yjpU/+4d8J/Apug/StchyaCjaPvR+gAu65IMo6gycT/SvJl
	YoEHES8zk4yA2tm9Q9AlWRl/tHtEpLLQuxdNEB73/Fyk3hiI4+IBxU748sw0uuWa
	LE7GS7UarOVAxM7G4SgNtNk2aBFtBSFYJ/1Sir6dBTk2/G/g==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy418b0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-efi@vger.kernel.org>; Tue, 15 Dec 2026 10:04:30 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso542263a91.2
        for <linux-efi@vger.kernel.org>; Tue, 15 Dec 2026 02:04:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797329070; x=1797933870; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cLj8fbnquegxVC/WI2OEjkE8VSjBoLZiuDky9fADwqc=;
        b=jZQVUVUjCBqoBjDYtYFzjkQP2Et3XyiQ3Nq52Bh/qBPZFKIZZXPKrg4BEyB1EBS2Zl
         huUcmQ/g/TQCst+Fagn++iMOt6KT1AJV0/PPmJ+ukmPoOeM/ZtcZXLpGmgMkD9JGrhoN
         pG55+4iwCJfaFSeSkzndtFjIUW6isW9t40vWC9k1YhqMa7mV1D8YErbR9Ixb+vZCFUhT
         u1idk42I1Kx9Xv50eMMqzUEyPWtvV9UE/02QB0H2QTyfE94DNkQpytUaglVEAtzGJoIQ
         aA7EwJPeuio6rNTqekZoECsjpIPMPD5p2mU4BI2jeSSGfCOO2TEwxCLWMlObA3/Q9pX7
         idAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329070; x=1797933870;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=cLj8fbnquegxVC/WI2OEjkE8VSjBoLZiuDky9fADwqc=;
        b=TCpt+SvR3LRYSv4WUuyT+z9wrUnf4lNBfKiQWCuPwqSb2l9rWH/HMo9+of9DsCOuGr
         9ja3guJTW9WTF26Xy/74W5iqSew/yhjfZ2MpH5T20VK5AiUY7ZW0CbCKxzllmvkutRXf
         kGBRp/raYd7ZTylo2rfbmrRiaQF51dI7Q4nSvlp7Ep4Gt7aEqHT4cgQAhb1IGXvALuvx
         kBs6YNvFsbCVnexL9eecoUoJ+N1oQLPGAXxmopMIoSNcZ2PrNjZ+kBzCPycA/M78HI3y
         0Fv24IoTj/0lgedCkh1pKhZA2EDEynTmRr1C/Z5dUbcNlzZdJR69NCe5uEBXAgP33FG+
         V9yA==
X-Gm-Message-State: AB4q+uHRpQYqRpa3QI53fflm5tsz57ICabfbhkLliPwxIWosDhMppdpC
	PyJGyebM6DaQEHvhy7amFMG6XDykR/uDcOXwlxOrSiVigSFnJa3jnLmXKeNkmjegHwuPlMxYuHT
	KhHwFuMptDZ7Rc4yPzD+yvfyLFB+2u5CgaBpA7XW6S7+4OBrKa1vW3Ojnwm7RNh4=
X-Gm-Gg: AZFdTZdVQ8YKm9ldxinAArkuekC4xkvpdaCYAOblpzRJEM+5txIpFon2IzsCfbvLbjG
	YChhDYvYtp4LhxmuuQOCxcOGE3MwSCDXSxrVk1Vh/bonFrP/ND7y5x6W+lO7AY+8ngzNGuVWMCn
	LdaYEi87HQVcB0lSOVm3d1DmbZVWHHwbvHSsKU6IYa2XcV7ylwQ9a1fSatV9ih8rUoE87DTylvs
	cb15LYL0oyaCT1+/Fmq7g4WpNXXQtlED++9JRTdJFLVSjVOr4ySabZrZNK08H/+o00iiW+stfUI
	+CFn9/L2ahGhFP3tb/6E8tOa9/sKy8ZTcJmO3hwX52jgVO/HHvIANLGQfdsNYxxzZqosbhcL5qZ
	zvIQmcVCAEaPngPbfpedRkaF/FDAXtbrlic7XqnGvX5BZiahHBu91KA3cByabXoWVeWNWLdkVNX
	OpiWS9pUFPDw==
X-Received: by 2002:a17:90b:3c11:b0:3b5:a01a:2bde with SMTP id 98e67ed59e1d1-3b93147a250mr1419182a91.20.1797329070035;
        Tue, 15 Dec 2026 02:04:30 -0800 (PST)
X-Received: by 2002:a17:90b:3c11:b0:3b5:a01a:2bde with SMTP id 98e67ed59e1d1-3b93147a250mr1419155a91.20.1797329069495;
        Tue, 15 Dec 2026 02:04:29 -0800 (PST)
Received: from hu-hdev-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b930521528sm1780125a91.4.2026.12.15.02.04.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:04:29 -0800 (PST)
From: Harshal Dev <harshal.dev@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 15:34:05 +0530
Subject: [PATCH] efi: efivars: Use uninterruptible down() in
 efivars_unregister()
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-efi-null-and-lock-fix-v1-1-f53be10a348d@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAJQQIWsC/x2MWwqAIBAArxL73UIKPegq0Ue5ay2JhlIE0t2TP
 gdmJkPiKJxgrDJEviVJ8AVUXYHZF78xChUG3ehOadUiW0F/OYeLJ3TBHGjlQVoN9Zb1QF0PpT1
 j8Z7/O83v+wHwhuLTZwAAAA==
X-Change-ID: 20261215-efi-null-and-lock-fix-dbcd7fe28d67
To: Ard Biesheuvel <ardb@kernel.org>,
        Ilias Apalodimas <ilias.apalodimas@linaro.org>,
        Matt Fleming <matt@codeblueprint.co.uk>,
        Sylvain Chouleur <sylvain.chouleur@intel.com>
Cc: linux-efi@vger.kernel.org, stable@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797329065; l=1320;
 i=harshal.dev@oss.qualcomm.com; s=20251124; h=from:subject:message-id;
 bh=XtRhBzBlZGV0nXTaLL5oycdmeyIeWSqDXrsVjDPB+qs=;
 b=7Zg3/Uch5Z9j/K9SDlVE/T8YjLqQgN2CXc4Px/pFIQguat7r3mkpgCPuUEpCH8bxCVtOtQFAK
 7yRA+3TZSVXC+FaRG+Dw/J4mD9MftLOCbU/RsQRR6qoKXDJUQ8/bnMI
X-Developer-Key: i=harshal.dev@oss.qualcomm.com; a=ed25519;
 pk=SHJ8K4SglF5t7KmfMKXl6Mby40WczSeLs4Qus7yFO7c=
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b2110ae cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=EMC_cGH7r8lbL5LBQxwA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: k82bkm2LP6J-mkaK23xC9tICajJZglmx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOSBTYWx0ZWRfX+Zn2hlDbtHiH
 5zXf902jtYm+IfoYslhm+fRU59TtTZncVVvIr4tlfmsaFIQJqlFhunUU/J4QOv0uY8mFJLH2ox6
 ngCEBOQCtYqGdbgJiKYUeUUzXud+IRSNleHB4GavCIQFrP6uZN7xorxGMIfNFKWtAdAlMm6QBPm
 48Mw1aesJoGnnwfvQ1YSII6PueJ8wdVvc8ggD/xuyUQVMIcSnm1cfwiRiq9SzJz3pKQXrZS/8if
 SIswH9bprpT9FQYu6Jb+tLZa8arlJfvNTpuuUsgeCGemzjNB4SmmyPOhsy3ZvekiNU8jB+VaoED
 QAofbo9lscL8QyepC6cGYQCEoyooc6dN7N3XPtsVLlK/z6ofqlx1Vru6tsIh0qiVsor89iTU1Yx
 33XNoqgGaTxtXpPsQBgvJxtd8xgyXjGc+iSFis39xBO2DeWegiYqsVIwu8K9L5JKV3KNam9MqFS
 nJbDanyolfleyQi7j8w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOSBTYWx0ZWRfX/4U0VOg+1Zqk
 oV/EXUN9GbVuVkFpkDENMdKJujfWZ/kFglhGJozmcRDuOP5KEdzC9vcGrNJFKEDgEpZJxqSfRgN
 TGQZvCJrWLdpUm9wZ60DNdtgrglrAi4=
X-Proofpoint-GUID: k82bkm2LP6J-mkaK23xC9tICajJZglmx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150039

All efi drivers call efivars_unregister() in their removal path and enter
and interruptible sleep via down_interruptible() when an efi callback is
already in flight.

If the sleeping thread is interrupted, efivars_unregister() returns -EINTR
and the driver is removed resulting in dangling __efivar->ops pointers.
A subsequent call to __efivar->ops would thus cause a kernel panic or
crash.

Use down() instead of down_interruptible() to ensure that the driver is
not removed until the efi callback releases the efivars_lock.

Fixes: 21b3ddd39fee ("efi: Don't use spinlocks for efi vars")
Signed-off-by: Harshal Dev <harshal.dev@oss.qualcomm.com>
---
 drivers/firmware/efi/vars.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/firmware/efi/vars.c b/drivers/firmware/efi/vars.c
index f9c28fbdb26d..5771a09b060e 100644
--- a/drivers/firmware/efi/vars.c
+++ b/drivers/firmware/efi/vars.c
@@ -105,7 +105,7 @@ int efivars_unregister(struct efivars *efivars)
 {
 	int rv;
 
-	if (down_interruptible(&efivars_lock))
+	if (down(&efivars_lock))
 		return -EINTR;
 
 	if (!__efivars) {

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261215-efi-null-and-lock-fix-dbcd7fe28d67

Best regards,
-- 
Harshal Dev <harshal.dev@oss.qualcomm.com>

