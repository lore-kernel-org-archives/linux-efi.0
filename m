Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796241287;
	b=wQPvCQNx6yJiRc29bbYXvg9XOb/3TZjsmGmrBsL1F4xWNJ+xmiYfQmtCWQfiGrbFZduo
	 CELBbdglm7ucFf0osRZJvZBPcEsZgsJjah/6vUOzysuiz40PNddqu96HzPwVw3zWsz9zR
	 W9us6Vdu8PTImvOnde5bttInvHCkhuoM1Gc27ndmMUaP31HqmuSVTiZXooei7YWYAf1nn
	 mv+ctpiXG+8h45jyrGsJ9bYD5LdIWlm5+9rsAn17cCj9gUyt74Tsc34LMnu9QMf2pCHl4
	 uV8wO1sL9jyXxvB6sjuUjNC1plxKOr2OsBZM3h934Bl7f34sRLHFJHOK2yQJpk9fPgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796241287;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=u9dDl6dDfHkl3iDhRC+5eIlJ/PY99wEEVgtETV8XrdE=;
	b=IrrmXSk1FrCRDCBLOTl7xHLI8cgbK2NRt/s78K6qovB2JE8nANkfFaUJ8T7fHWY8fDYi
	 FF59EnSWawehO7L+VmQS1g19hKGZkf96olade+7rZyiCxPifVeHrfuAQLwUZxqwN/yAsA
	 RCXtyKYINn7Zpw9hsZ5mOpxI55By6ueVkSsCXCt6VmxXASTB3vAHltpLZu93Dh2AoC7Lb
	 Kt8A4nwItnQ6sFRR4t/RBN6tL1hilnOR8mIZtShmlGCF9JqNdS6f0Q06htdTpychPzRUr
	 uoVu0lvuowlCYDUX88yUl+rGfPv0Ywguu4mfnOiQHOOGjmd5A6GhnuTGRnMVPDFtHOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KgTLQcBU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aAcwQkeg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43F59606A322
	for <linux-efi@vger.kernel.org>; Wed,  2 Dec 2026 19:54:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43F59606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KgTLQcBU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aAcwQkeg
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2IuE9q2496106
	for <linux-efi@vger.kernel.org>; Wed, 2 Dec 2026 19:54:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	u9dDl6dDfHkl3iDhRC+5eIlJ/PY99wEEVgtETV8XrdE=; b=KgTLQcBU1MojGgQL
	Hc1BZjV4Y7AqskLbcSDsV8NW+UtN1HxSp2rvMaGIgvavK1FRUjI8FDiw5+mP/oNI
	kIKZYhUAavd0rwWrfOusSbg9vEV6YawUF5GtTaGj8d5MuMUd5Wq/f1XGTLWvjmwa
	VoqupZoOzXMMlK8oIOdOlQ49uDJAh1XII055A3eaRwjmDGO5S8n1tXVV5eXGUzJj
	Z5XJNB9mTdqAXvn/smJWRas/kGvq9iaoukf8MkUOGJqyxQXqJqDfVeaHAGQLGlV4
	MBqdXrDcJi/W7Kk2Qjm3UJ0PbP+koJ2/+MAyvKX7LuXgC+GfuS0dqwwdLEL9NYOv
	E/JAsg==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jajuq1y5y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-efi@vger.kernel.org>; Wed, 02 Dec 2026 19:54:46 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-139b62317d0so20825997c88.0
        for <linux-efi@vger.kernel.org>; Wed, 02 Dec 2026 11:54:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796241286; x=1796846086; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=u9dDl6dDfHkl3iDhRC+5eIlJ/PY99wEEVgtETV8XrdE=;
        b=aAcwQkeg1+yUSYRPg0zSAsx1v/uFhcLQDzopf+r3/NaLWKjfNHYgxvvyX9x1Ekyklu
         Q4ULS8G36SE4+wwQVwQidrjGhEg1bqKg0Wu5ippBcLU61ur9q8CzJxFUrEi5A6OqJNcP
         8B3Bw17rpdN69l0Quc3vr3NmYm6kphsSJTRkflr+tHEQDfC74AR8/3B2Rg26vF4t6B3y
         4p7v8ef09a4sSo2AlGLM2hl2+uXOQ6q8KMdEqlMXoaxnZ10Tpo4ddJBhCkhTdki1AZ+P
         fP2+oxV3zVEkA3WRCK8nXQk/A6YDtDsInPP16yqzaOWdzS0M/ZfwbMedpNH8eS/sP9kC
         Zkdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796241286; x=1796846086;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u9dDl6dDfHkl3iDhRC+5eIlJ/PY99wEEVgtETV8XrdE=;
        b=QrAv+tytlEaadmw5V2DV6V0EiIw9R9TB2//AdEL3hJ+itejXmyyww/rTTCx4UiN6L4
         TUVRGhR4ALmI9RD17aCybD3bRnx+RjkpWKgSCscTSnOp7nxBQZgfYKOUyPRuuFcumQl0
         hjk4UPEnAHxKBuGGjffCSXHM9MJth6nYJ+i0q+qad65mmiczYaziYY6W88EVjkcJGhgC
         C9i6YTq5wB+FzgjYwD0r+8wGskZPhHfcq6dJ1VpRQ9MQRKC3YtVwbF71Xcso3DJC2hVF
         rkWP4vuhlrS5Mc1mwfyvC8rkalC31hwR+W668P60jHozBSVEj1yclDE3EoRjPDPpIOno
         gxBA==
X-Forwarded-Encrypted: i=1; AL+hErHP6h0yfy3F/ibbQBFrCTYY4JSvdHI+zf5+j3LzkY4RycvTz0qkIS1D+bEUMQ3W2Sp/nqFM5S/Ei54=@vger.kernel.org
X-Gm-Message-State: APuU4Z8f2dzqHuYk8F3jMHn720DzVlgvI3wc9x399wR3UmflJBqzgB4S
	7lDEqwE/N1mVXEP53wNrMnzCqQs6uJvc5xpvOXvlgFXPVx2I1c+/f42EXIb78angC3gywsdBALM
	/laGwHSoZH7tHew+NkExbPgrAAxAaRlKEu5VycomUKxlMM9b93+bEy86wM89D0H0=
X-Gm-Gg: AZFdTZdRsQd2GBR32QfJgTV9DGH+jUo6ZYyaqJRmJTydhvZkRTD5MNyqv1Fffg8cG8n
	PlEwf/JbORURdCxkd1nx+x1cIN3DFACw21IFT05YsifZM28JdrgaP5xhgkVcrVMx5iff5zMG+K9
	7kWNAX7gB+MrjRY792zqoMntDxGVD1D0LPNcgkKE9Z/+jlr3BpSTHqYv3PflWrscn9QB7ggxyiB
	l2w+QoPirhaj1b8uL/q2RJO7sqk4m4dusQbQb4x8/A6M8eS4H3Ycu83eQYEw34ymEIaQv9WQO4m
	6jJzAZJPb/6dT6qBZqL+gz+Pj4Uuwi3od+z9kknr/VatsumcTkwq3upDotfCBXYDUf9moUefKgk
	UK5zwskL1MfeSW48I33XsHFfB0nimv1CSyllT17ZAFud/N2b69DRa/rPrj8o/3iGCPmGwo7Ys0I
	pdKZz+2gXz7Lzv2RD9GvO0ui6XQ+k=
X-Received: by 2002:a05:701a:ccc8:20b0:196:e254:db24 with SMTP id a92af1059eb24-1b5568d32bdmr41046283c88.21.1796241285441;
        Wed, 02 Dec 2026 11:54:45 -0800 (PST)
X-Received: by 2002:a05:701a:ccc8:20b0:196:e254:db24 with SMTP id a92af1059eb24-1b5568d32bdmr41046067c88.21.1796241280113;
        Wed, 02 Dec 2026 11:54:40 -0800 (PST)
Received: from localhost (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm150370677c88.14.2026.12.02.11.54.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 11:54:39 -0800 (PST)
Date: Wed, 2 Dec 2026 11:54:35 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: Alexandre Ghiti <alex@ghiti.fr>, Albert Ou <aou@eecs.berkeley.edu>,
        Ard
 Biesheuvel <ardb@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Jonathan Corbet <corbet@lwn.net>,
        Ilias Apalodimas
 <ilias.apalodimas@linaro.org>,
        Justin Stitt <justinstitt@google.com>,
        linux-arm-kernel@lists.infradead.org, linux-doc@vger.kernel.org,
        linux-efi@vger.kernel.org, linux-riscv@lists.infradead.org,
        llvm@lists.linux.dev, Mark Rutland <mark.rutland@arm.com>,
        Bill Wendling
 <morbo@google.com>,
        Nathan Chancellor <nathan@kernel.org>,
        Nick Desaulniers
 <ndesaulniers@google.com>,
        Palmer Dabbelt <palmer@dabbelt.com>, Paul
 Walmsley <pjw@kernel.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan
 <skhan@linuxfoundation.org>, Will Deacon <will@kernel.org>,
        linux-integrity@vger.kernel.org, patches@lists.linux.dev,
        Piotr
 =?ISO-8859-1?Q?Kr=F3l?= <piotr.krol@3mdeb.com>,
        Ross Philipson
 <ross.philipson@gmail.com>
Subject: Re: [PATCH v3 09/11] arm64: drtm: Call UNPROTECT_MEMORY
Message-ID: <20261202115435.0000430c@oss.qualcomm.com>
In-Reply-To: <9-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
References: <0-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
	<9-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=B8QsQ+tM c=1 sm=1 tr=0 ts=6b107786 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=Ikd4Dj_1AAAA:8 a=EUspDBNiAAAA:8 a=mMb7A8rjthaqvPkL_QoA:9 a=CjuIK1q_8ugA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3OSBTYWx0ZWRfX9EnGKFm2Znvf
 nCd35V0mAqVlZ4BG13sy2jqdeSpfL72pQFt+HGmhSeRCACIoccNYMAQpc1qkKXK+lHME3i8SKYJ
 gBKXrQTc5plHRjP+RHMbAe48Ld/Um18=
X-Proofpoint-ORIG-GUID: jMkrKqVBeix2J4QnchKWLc39XQNMxQGB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3OSBTYWx0ZWRfX7uxxyS+jzLeM
 0egsWoRl1uPYkQktyJaj8EYojpMjYBktp5bDGwpcx9B40yMcrlThGqKply1U/da/riP1CvrVbv6
 aSsClXPF0ePCBiNAizOivbTikgS9L6VYEYkQGzlDe7fR57IBOYgAXiIvgZTTEJefsStP8F9t0ML
 gWNRHrF79nZodfQafF/3sox3E4De2deY/0ylEtBsVxaL3pQsJwDBmBp3aWnJDY2Q3M6i22rNj36
 397dLbRRzaPOXQ2Eg8FEtrx2yJBw0FMLa+WRwFZmA/1JnvAM58a94UxhT3V6C7a0vkZpXHOc3vC
 AvHgzdRpn/PsNDSH9WFblqvv0YgYSBMsRkCuQ/yJ5je44ndfNOtBOaJ8YxcebAZR0jjoLYA0+4o
 P0tOFuKrVpjt6Le9pE8NRNcSVLC0fWLZypQfoSvIP27xytOr1Dc20Bpn1wpvTQ+qQiPRHFHIrFi
 5W5W3WKymSwOHsI1tPg==
X-Proofpoint-GUID: jMkrKqVBeix2J4QnchKWLc39XQNMxQGB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_05,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0 suspectscore=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020079

On Fri, 20 Nov 2026 13:52:02 -0400
Jason Gunthorpe <jgg@nvidia.com> wrote:

> The stub always requests ARM_DRTM_LAUNCH_DMA_COMPLETE. On a system
> with an SMMU the COMPLETE option is sanely implemented using the SMMU
> global abort register. DMA_COMPLETE should be mostly a no-op. It
> seems to be designed for the region protection mode that Linux does
> not use.
> 
> However, the FW can still do something interesting under it and we
> should call it. Choose late_initcall as we know the SMMU drivers are
> loaded by then. If some platform does actually block DMA beyond the
> SMMU, then this would result in a noisy failure of built-in driver
> DMA, not a silent security gap.
> 
> The platforms I'm aware of are OK with this placement, and it is a
> reasonable place to start.
> 
> Signed-off-by: Jason Gunthorpe <jgg@nvidia.com>

I didn't comment on 4-8. Whilst they look fine to me, they sit out of
my normal playground so I don't feel tagging would be appropriate.

Given the essay below on when this works and when it doesn't this seems
as good as it can be for now.

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

> ---
>  drivers/firmware/drtm/arm64.c | 39 +++++++++++++++++++++++++++++++++++
>  1 file changed, 39 insertions(+)
> 
> diff --git a/drivers/firmware/drtm/arm64.c b/drivers/firmware/drtm/arm64.c
> index bf736ceb7f0368..07783d55275fd0 100644
> --- a/drivers/firmware/drtm/arm64.c
> +++ b/drivers/firmware/drtm/arm64.c
> @@ -3,8 +3,47 @@
>   *
>   * Support functions for ARM DEN 0113 "DRTM Architecture for Arm"
>   */
> +#include <linux/bug.h>
>  #include <linux/efi.h>
> +#include <linux/init.h>
> +#include <linux/printk.h>
>  
>  #include <asm/drtm.h>
>  
>  struct arm64_drtm_handoff drtm_handoff __efi_data_handoff;
> +
> +static int __init arm64_drtm_unprotect_memory(void)
> +{
> +	s64 status;
> +
> +	if (!drtm_handoff.drtm_enabled)
> +		return 0;
> +
> +	/*
> +	 * Currently Linux can only fully support a DRTM implementation that
> +	 * relies only on the SMMU. This should be called directly after
> +	 * attaching a driver to every SMMU but before binding any drivers that
> +	 * want to use devices attached to the SMMU. Our boot flow does not have
> +	 * a way to do that, so for now call it here.
> +	 *
> +	 * For SMMU based implementations their UNPROTECT_MEMORY is probably a
> +	 * NOP since touching the SMMU here is forbidden by spec, but they may
> +	 * still do something interesting so be sure to still call it.
> +	 *
> +	 * The stub excludes the most likely case of non-SMMU by only using
> +	 * ARM_DRTM_DMA_PROTECTION_COMPLETE, which is defined as:
> +	 *    Complete DMA protection is hardware-based enforcement at the SMMU
> +	 *    that blocks all DMA from Non- secure devices."
> +	 *
> +	 * For now if people have such systems they cannot include built-in
> +	 * drivers for any DMA devices, those have to be modules to be ordered
> +	 * after this.
> +	 */
> +	status = arm_drtm_unprotect_memory();
> +	WARN(status != ARM_DRTM_SUCCESS,
> +	     "DRTM: failed to unprotect memory (x0=%lld)", status);
> +	if (status == ARM_DRTM_SUCCESS)
> +		pr_info("DRTM: launch completed\n");
> +	return 0;
> +}
> +late_initcall_sync(arm64_drtm_unprotect_memory);

