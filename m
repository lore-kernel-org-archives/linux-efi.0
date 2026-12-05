Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796496602;
	b=4ovBM/bm/uwvmrxrnE14iyKE61Sl3IvtkQcRqOf0KMtIJvZmWJKgTRB9lw0WY5u4N/ZR
	 CBOHNmJB3IPMha062wphwvkBlecYCW57i+zPMIrN8XPcWbTJ4Y0VHNUscmpY1MvO/gKcS
	 p1d0WXosZQ+uKxSo/XB3A0khxobvPYdqY4X7x1gvQeinV9b1DFWGZvxg2UTAUC8yr9d8U
	 QEvNCse7cis34ryMRkOaS+UCHeKFT4ua49vYQmnKZj/+sKkTz84yTt+Q3xcHObxkxXufG
	 ZWeFCClM5kukBKDpUJ1ZDAC6vi5nh+L1g4BqkXxMAEo8r0aN7updu8nPC1c94B0EDOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796496602;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=f3pJpPtRhcBID7eGpG+yy6B8b226+A70kW6Os8UyRs0=;
	b=uCnJPXTNC+GgbWJh1aVYmChcH3iQ5NnH72RIFuc3iKKmi4T1mmTLHoyQSqFQgmhkbHtr
	 V1KQT/RYFwo56JYXWoJDwS6bdOTkn3A1TKbM6OpRczfMKHNxdLjqW6jxLj/hIEe/ZqkIs
	 9SVaa7mw/cyB5/xtpTFN1yfM9U34cX5zVA9s/iqthvw4vXCWfGQTanus91s+IvYfxzqPa
	 wRm759+LoMucQUZqLtfG343KetDDLWp4vCmh2GlDSVcvTBLhRbBSHSA/xgfLt5B21mGkk
	 7l3SNJ4qXGdFr5/BsVNNMF6muW8V0MGL42XmSTCgL6C5Q4uzswWC8lFTW+yxmEzsvYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GepO6JcX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U7fkN28T;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8185C606A684
	for <linux-efi@vger.kernel.org>; Sat,  5 Dec 2026 18:49:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8185C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GepO6JcX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U7fkN28T
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5Gmg0l349542
	for <linux-efi@vger.kernel.org>; Sat, 5 Dec 2026 18:49:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=f3pJpPtRhcBID7eGpG+yy6
	B8b226+A70kW6Os8UyRs0=; b=GepO6JcX7sanTKCCKn7iMV83JgdczAdaIhV0gO
	oTxKWyCq5jE/Xso5pT3/Jb2mrIijc7OEzgIsFxy1qjHJAhk4aGuVKzDtxA0ZO962
	JyjiTn/fwgrnl8DXlrxDyNrW5HNQs0nI68TfwDuBQaPbS3xsI0ytXWq7JGnuwrUx
	NMCOKiNLYqzxymnliwCx6dB8prHYKCsOjyuevn0ogAhfQBaQSjG3c3VgZooTgeyd
	eJeu/s7+G8BDgHaqS1OmS3IWIf7QmAFsUKZjwP8KNtKqRTCvHvERjXOEtK22nu0R
	+uBS/HOR1b3dp+bjUsiOgRc3yQBWhqkdA18J6gCFh1uZFEug==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvsttk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-efi@vger.kernel.org>; Sat, 05 Dec 2026 18:49:58 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d899e4b4fbso448462137.2
        for <linux-efi@vger.kernel.org>; Sat, 05 Dec 2026 10:49:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796496597; x=1797101397; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=f3pJpPtRhcBID7eGpG+yy6B8b226+A70kW6Os8UyRs0=;
        b=U7fkN28TVcTH+OmClSOje/Qsj9xpHBUJVecWE3dskz4dWojsFmUHvNGlBbS1/zoRb+
         yF4yYRIWwIYEKB9VKSUYsp1uuMOPg4aqenvzW50GzZ+it5sLselpz3z1Se4cNQWbGY+b
         fr/JrZEiSkR458gk+DqM4UeMWCiTfso3NIua8vQ90K/fpY+stTb5aFG4MGizpQNUgUjT
         unDGi5godNRcf3i92oh7FZgVeBB70mM6e+gjZWguElMCUd6W4684SvmIYInloDiLAGuf
         8nNzzHQ3sAtOhQPdJE32bYXEB5+dvarrihjIaXCvlJrIztHc8o0q4/cS2IDOfXWjh3n9
         pFJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796496597; x=1797101397;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=f3pJpPtRhcBID7eGpG+yy6B8b226+A70kW6Os8UyRs0=;
        b=ih2IdlNWp4P37ReeG1WgU+fMvPmi4RAQNlKw4+NQyOBRJEiN/LEHh4clHYYhH1CUgc
         gk4+4FU/ixH0RO6qNngTvzIoRozoqRu0VORQZ5u2OJgg0My02VGbTTN/oLWNLt/CYp5N
         uiC8eQDY+tDIhBHJeIqbGz9AyMcNACsyCpvi1YvIIrG7JjIMM503OO8ss72hMZXsYckV
         K44n10q66k3W0FSfgelY24GieDJkwQa2KmIAnK8C0j9ytlGoL8waRCei3pkY7DSnnzPH
         +wbnzFAOqOLNcPU42i05RQ0SKYIl7BtmtVfnKN4xlTIHVBTfwSU5HQZNShAVRKb/+ULl
         Y7iQ==
X-Forwarded-Encrypted: i=1; AL+hErHbUH3t3hhdWSKSWi8Oj/PfC4jX/3fJlyUdbhR07M60ahSN4wgJxv0u6x0BuenA3g3m/AX0JyiLB+c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUgcWAkrFqltFj+AE3eE5rdV+1DawIsT8Ky2tS9+VL8sPyUKUn
	gWFQQydflMddKD1z7uU+omacKC2Iq5WdHIQTS8MWu9sHbvJDSYvQeJsxum3lMpy+GXCQbuP5YDU
	nBcjuJ9Czkjg8atJzb7VwYY1FAEUkJpj4rHwja84XJP6tPMacSAJa9XQZMIGN4kY=
X-Gm-Gg: AZFdTZcejj0te6tbj8rmEPjHKsMRDOZnfvCeZ2EA8qo3Of1UcpmrtJjMZ71UaDon08d
	5bczPD8ltqIo+2b5OMFbanVr0kJNy0+kYpBfn5fQPcjcMhv7S9hhL47n9UzQQT/kFcFqTmPaZ5a
	vazelfYXUsFizbc+69eVYp3e9aDzHNbJ5imzNc8Sbie6wEq8n2UBGBuVQpnxBbhYPmRcbA9Iwf1
	8ERW8qd9a/4B9ce4bMaub702pxz5p+34Lecb1VnH9qPfcILV+ubSqyuA1ygRtlq5nF+AHAYCPwt
	MDVX7pqKeDONDV097XLVO3+Ngb15OgLF7Nj19uMLgx7liB3hW/aI+KtgzhCBH0Kiupm4zQnzg6K
	LoIltb4M3BpJsYUwApKXPNtdljr+WJN1rwtHZ7Ex/3faDZ3sGwp3OHcfLCS1RGQ==
X-Received: by 2002:a05:6102:509f:b0:7c3:a6f0:99cb with SMTP id ada2fe7eead31-7daec846a7cmr4730154137.33.1796496597231;
        Sat, 05 Dec 2026 10:49:57 -0800 (PST)
X-Received: by 2002:a05:6102:509f:b0:7c3:a6f0:99cb with SMTP id ada2fe7eead31-7daec846a7cmr4730142137.33.1796496596733;
        Sat, 05 Dec 2026 10:49:56 -0800 (PST)
Received: from localhost ([2a00:23c4:e5c9:901:c496:8838:86d0:bc8c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm11829892f8f.55.2026.12.05.10.49.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 10:49:55 -0800 (PST)
From: Christopher Obbard <chris.obbard@oss.qualcomm.com>
Date: Sat, 05 Dec 2026 18:49:43 +0000
Subject: [PATCH] efi/libstub: arm64: Work around EBS failure on T14s Gen 6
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
Message-Id: <20261205-wip-obbardc-qcom-t14s-gen6-ebs-workaround-v1-1-546dd3885e38@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXNTQ6CMBBA4auQWTtJp1gSvYpx0Z8Rq7HFGRATw
 t1FXX6b9xZQlswKx2YB4VfWXMsG2jUQr770jDltBmtsR9Y4nPOANQQvKeIz1geOtFfsuXTIQXG
 ucvdSp5Lw4IIzgVpLxLD1BuFLfv9ep/PfOoUbx/E7gHX9AAiIGpyNAAAA
X-Change-ID: 20261205-wip-obbardc-qcom-t14s-gen6-ebs-workaround-95b50b13211e
To: Ard Biesheuvel <ardb@kernel.org>,
        Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: Bjorn Andersson <andersson@kernel.org>, Johan Hovold <johan@kernel.org>,
        Marc Zyngier <maz@kernel.org>, linux-efi@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org,
        Christopher Obbard <chris.obbard@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=9690;
 i=chris.obbard@oss.qualcomm.com; h=from:subject:message-id;
 bh=PMbbnTya1gUdvKFGf+o4E7UjaOJVnmwEoObCeyiH+yU=;
 b=owEBbQKS/ZANAwAKAWNNxPBocEb4AcsmYgBrFFzOh78NGrfjG6jSInuKT2QcfNfAUJhfo3a4K
 0dBKENV0geJAjMEAAEKAB0WIQTxi9yLbCX5CqI9UXRjTcTwaHBG+AUCaxRczgAKCRBjTcTwaHBG
 +EyYD/9dZRgPyykLYqWD36av8tjAkobS295G+oD+Qj4WPakqpI8TThhcKIU289joCCzn3kS64+/
 XwY5+u+p+RjWG+XQ6bIP9vqvvQgdYfKAkw7UAysuOD5xfa+ULozHl7XhDFr0aE4JzyABKlYLWor
 IRhWuTv4ZHSVHiUAV402CD8VH6tB/F3AFgJYzRgCNZjEnwBirab47bs3LU/8IKGEhUOgBkQgGhz
 80XXxE2u+lPKJc2oEf8wHwkQ33PlJaJ1PEWTE7IqOi3KfUsA/E4nWxyPbgATMwQqesOSpcYj4DX
 0OF232s3VQeP87kCCpZAMZ8UCOB8sPt8ehSD+tQduTlg27zIeF5cBTtJ7fEALlvCSTM+wtyCTNc
 R5z0Y9UriMpao1dz+0TiWmc3IqOTNhjyi7bTijV/UWmq7js4YvePd5FlTVxGn0TOwyr4Xm8vqAW
 I7+/LQhk5ttNSuPiXz7UELwj8X+Gd5qcwXIlW/W9HdTKigzkGfrbx0181k2JB+7Cfnryy8nGp1r
 W9hA/B74R+6y5IeY6cUwuW+SFSLM4ox7X6ZlZfFmVVJbt+WOorBbx41+W1wDQEDmp12QU3FiuLP
 emlLIy71GARS7JC4v0hCPYUKOkShyU0pIeMOkLo2/aWbisqDr+zieh/zUK8DVv2M3Wmpb0yLtIK
 fU6dnCVEjYFcG4A==
X-Developer-Key: i=chris.obbard@oss.qualcomm.com; a=openpgp;
 fpr=F18BDC8B6C25F90AA23D5174634DC4F0687046F8
X-Proofpoint-GUID: f5qypl7timotuTHyj6j_s-s8_v3GHlHG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA3NCBTYWx0ZWRfX68yl2ddt4HVM
 3joPDxJFjpAxiwepYMCoGntIW4UdDvsCyoSyFphPk5ivs84Nnol7JIhXTF5hqx02pZi+U36kNjd
 rh4wER2RUcqSPO9EppzUnBAl4bMdKc+4hxnl/ccGA7ClpGpqaF17ShEq4RkfVlbrlBo8LdtQ0EF
 uvYv2xkSQIPxFqbYT2cgAAXICzdyJorvLDnpBhqyarSHuXlluOmwOILIeSsUY7lZKMtD4JSf0FU
 YyFaxq1CJVGzIrDcgnOmQ1jr0ubBNq7rW4dPpZfA1C7ILXEw3mXt4joVMg664j6fklopFpTKYcq
 hHsOgTlgOcJlPjGIq6E2tb6JViQO3HbmT2liQEkLGSxhy7UiZKkLYpzBxWch4vUsJAmDCdS366e
 +7FbsQUjgPtVTpD40yKnnnAdHUxW85j9A+wk6CRyeg/o4Z0jk4qD+6fK0Qj/18lQ9SV9yztpH7r
 vZ0NHoiqpGOXQfhE2tw==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b145cd6 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=zitRP-D0AAAA:8 a=EUspDBNiAAAA:8 a=g7N4U4CqP9XLFbj8HIYA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22 a=xwnAI6pc5liRhupp6brZ:22
X-Proofpoint-ORIG-GUID: f5qypl7timotuTHyj6j_s-s8_v3GHlHG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA3NCBTYWx0ZWRfX1HrShS6axFDI
 7I+lTHBZuflv2g2Du7bIC/Qr0Gg59ZEfQQ5PB/eJ2ynSFpwdG9SRYQcZvQo490qpaLo2RbYP5Yt
 iz4sMJj3iHfa1hH+hcCo2q/HtAw9mIw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1011
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612050074

The Lenovo ThinkPad T14s Gen 6 (Snapdragon X) suffers from intermittent
boot failures, with ExitBootServices() returning EFI_INVALID_PARAMETER
even after retrying.

This appears to be caused by the firmware allocating and freeing small
blocks of boot services data within ExitBootServices() before validating
the memory map key. These allocations seem to fall within the 256-byte
size class of the edk2 pool allocator. If no suitable free blocks are
available, the pool allocates a new page, changing the memory map and
invalidating the key.

Work around this issue by allocating 16 blocks of 200 bytes of boot
services data before obtaining the memory map. Free all but the last
block, which prevents its pool page from being returned to the page
allocator. This leaves suitable free blocks available for the firmware
without further changes to the memory map. The retained allocation is
reclaimed along with the rest of boot services memory.

Creating an event before ExitBootServices() and leaving it allocated
can also avoid the failure [1], but was not reliable across all boot
methods. This workaround addresses the underlying pool allocation
issue and was reliable across all tested boot methods.

Restrict the workaround to the affected machine by matching the
manufacturer and product family in SMBIOS. The failure was first
reported in 2024 and is still present in BIOS 2.30, so the workaround
is not restricted to specific firmware versions.

The workaround was tested on the affected machine across three boot
paths, with 75 boots in the failing state (60 forced, 15 natural), all
of which booted. Without the workaround, all 15 boots in the failing
state failed.

Link: https://lore.kernel.org/linux-arm-msm/Z0gn1N3IsP8r3gTA@hovoldconsulting.com/ [1]
Cc: stable@vger.kernel.org
Signed-off-by: Christopher Obbard <chris.obbard@oss.qualcomm.com>
---
The Lenovo ThinkPad T14s Gen 6 sometimes fails to boot because
ExitBootServices() returns EFI_INVALID_PARAMETER. The commit message
explains the cause and how this patch works around it.

Prior work
----------

Johan Hovold reported this failure on the T14s in November 2024 (see
the Link tag in the patch). He found that creating an event in the
BeforeExitBootServices group before calling ExitBootServices() can
make the call succeed, as long as the event stays allocated.
Signalling the event is often not needed. He also saw the failure
return on some boot paths, such as starting the kernel from a UEFI
shell startup.nsh.

This appears to work as a side effect of the firmware's pool
allocator. Creating the first event can cause the firmware to retain a
small allocation, keeping a pool page with free blocks available for
subsequent allocations. If this has already occurred during an earlier
boot stage, creating another event may not provide the same benefit.

The proposed workaround reserves suitable free blocks directly, without
relying on the side effects of event creation.

Testing
-------

The failure appears to occur when the boot services pool has no free
blocks of a suitable size when the kernel starts. This is the "failing
state" below. A test-only stub patch recorded whether each boot was in
that state. A boot services driver was used to force it by using up the
free blocks. Both can be posted if useful.

"Booted" means the kernel reached userspace; "failed" means it did not.

                         Forced failure state   Natural failure state
  Without workaround     5/5 failed             10/10 failed
  With workaround        60/60 booted           15/15 booted
  Freeing all 16 blocks  10/10 failed           -

The patch was tested using three boot paths: shim and GRUB; systemd-boot
with a UKI; and the firmware boot menu with a UKI. Initrds ranged from
60 MB to ~300 MB.

The workaround appears to leave about 11 free blocks in the failing
state, where the firmware needs 2. This figure comes from a model of the
edk2 pool allocator that was consistent with the results of all 75
logged boots. It was not counted directly.

Scope
-----

I have only reproduced the issue on the ThinkPad T14s Gen 6, so the
workaround is deliberately restricted to this machine to avoid modifying
the boot services pool on unaffected platforms.

The issue has been reported to Lenovo. If a firmware update fixes it,
the workaround can be limited to older firmware versions.

Feedback on whether a machine-specific workaround is preferable to
applying it unconditionally would be appreciated.

AI assistance
-------------

Claude Code (Opus 5.5) was used to develop the test tooling, execute
tests on the target hardware and collate the results. The results
were manually verified.
---
 drivers/firmware/efi/libstub/arm64.c           | 28 ++++++++++++++++
 drivers/firmware/efi/libstub/efi-stub-helper.c | 44 ++++++++++++++++++++++++++
 drivers/firmware/efi/libstub/efistub.h         |  1 +
 3 files changed, 73 insertions(+)

diff --git a/drivers/firmware/efi/libstub/arm64.c b/drivers/firmware/efi/libstub/arm64.c
index c190a3ac97001..d9077381d03fa 100644
--- a/drivers/firmware/efi/libstub/arm64.c
+++ b/drivers/firmware/efi/libstub/arm64.c
@@ -55,6 +55,32 @@ static bool system_needs_vamap(void)
 	return false;
 }
 
+static bool system_needs_ebs_pool_reserve(void)
+{
+	const struct efi_smbios_type1_record *record;
+	const u8 *str;
+
+	/*
+	 * The Lenovo ThinkPad T14s Gen 6 requires the ExitBootServices()
+	 * pool allocation workaround. Match the family string rather than
+	 * the product name, which contains Lenovo's machine type code.
+	 */
+	record = (struct efi_smbios_type1_record *)efi_get_smbios_record(1);
+	if (!record || record->header.length <
+		       offsetofend(struct efi_smbios_type1_record, family))
+		return false;
+
+	str = efi_get_smbios_string(record, manufacturer);
+	if (!str || strcmp(str, "LENOVO"))
+		return false;
+
+	str = efi_get_smbios_string(record, family);
+	if (!str || strcmp(str, "ThinkPad T14s Gen 6"))
+		return false;
+
+	return true;
+}
+
 efi_status_t check_platform_features(void)
 {
 	u64 tg;
@@ -67,6 +93,8 @@ efi_status_t check_platform_features(void)
 	if (VA_BITS_MIN >= 48 && !system_needs_vamap())
 		efi_novamap = true;
 
+	efi_ebs_pool_reserve = system_needs_ebs_pool_reserve();
+
 	/* UEFI mandates support for 4 KB granularity, no need to check */
 	if (IS_ENABLED(CONFIG_ARM64_4K_PAGES))
 		return EFI_SUCCESS;
diff --git a/drivers/firmware/efi/libstub/efi-stub-helper.c b/drivers/firmware/efi/libstub/efi-stub-helper.c
index e50deec996865..9eb60ee0c8391 100644
--- a/drivers/firmware/efi/libstub/efi-stub-helper.c
+++ b/drivers/firmware/efi/libstub/efi-stub-helper.c
@@ -21,6 +21,7 @@
 bool efi_nochunk;
 bool efi_nokaslr = !IS_ENABLED(CONFIG_RANDOMIZE_BASE);
 bool efi_novamap;
+bool efi_ebs_pool_reserve;
 
 static bool efi_noinitrd;
 static bool efi_nosoftreserve;
@@ -387,6 +388,46 @@ char *efi_convert_cmdline(efi_loaded_image_t *image)
 	return cmdline_addr;
 }
 
+#define EFI_EBS_POOL_RESERVE_BLOCKS	16
+#define EFI_EBS_POOL_RESERVE_SIZE	200
+
+/*
+ * The Lenovo ThinkPad T14s Gen 6 firmware appears to allocate and free
+ * boot services data within ExitBootServices() before validating the
+ * memory map key. If the pool has no suitable free blocks, these
+ * operations can change the memory map and invalidate the key.
+ *
+ * A 200 byte allocation falls in the 256 byte size class of the edk2
+ * pool allocator once the pool header and tail are included. Allocate
+ * 16 blocks which provides sufficient headroom in the observed failing
+ * state, based on both modelling and testing.
+ *
+ * Free all but the last block. Retaining this allocation prevents its
+ * pool page from being returned to the page allocator, leaving free
+ * blocks available for the firmware. The retained allocation can be
+ * reclaimed along with the rest of boot services memory.
+ */
+static void efi_reserve_ebs_pool(void)
+{
+	void *blocks[EFI_EBS_POOL_RESERVE_BLOCKS];
+	int i, n;
+
+	efi_warn("Working around broken ExitBootServices()\n");
+
+	for (n = 0; n < EFI_EBS_POOL_RESERVE_BLOCKS; n++) {
+		if (efi_bs_call(allocate_pool, EFI_BOOT_SERVICES_DATA,
+				EFI_EBS_POOL_RESERVE_SIZE,
+				&blocks[n]) != EFI_SUCCESS)
+			break;
+	}
+
+	if (n != EFI_EBS_POOL_RESERVE_BLOCKS)
+		efi_warn("Failed to fully populate ExitBootServices() reserve pool\n");
+
+	for (i = 0; i < n - 1; i++)
+		efi_bs_call(free_pool, blocks[i]);
+}
+
 /**
  * efi_exit_boot_services() - Exit boot services
  * @handle:	handle of the exiting image
@@ -411,6 +452,9 @@ efi_status_t efi_exit_boot_services(void *handle, void *priv,
 	if (efi_disable_pci_dma)
 		efi_pci_disable_bridge_busmaster();
 
+	if (efi_ebs_pool_reserve)
+		efi_reserve_ebs_pool();
+
 	status = efi_get_memory_map(&map, true);
 	if (status != EFI_SUCCESS)
 		return status;
diff --git a/drivers/firmware/efi/libstub/efistub.h b/drivers/firmware/efi/libstub/efistub.h
index df3f88f4786b8..4a1b86d995eae 100644
--- a/drivers/firmware/efi/libstub/efistub.h
+++ b/drivers/firmware/efi/libstub/efistub.h
@@ -44,6 +44,7 @@ extern bool efi_nokaslr;
 extern int efi_loglevel;
 extern int efi_mem_encrypt;
 extern bool efi_novamap;
+extern bool efi_ebs_pool_reserve;
 extern const efi_system_table_t *efi_system_table;
 
 typedef union efi_dxe_services_table efi_dxe_services_table_t;

---
base-commit: 697ced232513751c6924629ef8765911e613fd1c
change-id: 20261205-wip-obbardc-qcom-t14s-gen6-ebs-workaround-95b50b13211e

Best regards,
--  
Christopher Obbard

