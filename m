Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797572909;
	b=o5kURT7fqiz9rsJnj85yeSVk2eY7o86YvP1JfCxuszvn5808txtJtN5yyDa7d/3Zo5qo
	 9QTzVaFm0y8GV74abST2DhbyWEBFK9Ou+7rD2SGRSaVKbnet5SuMBX7xwhweV0yiLpqPc
	 uRdaOyOPuyXF8KbIJ8G8qzPaFE0vmS53vow3PdqFfPDKYw73OJo4beP0g2P97GEjqKZjQ
	 2pSQhk9GTGRenJ/pbsZ+GDmDMsiKLoALjQ4v2LB2bVAkWss1zBbV2pT8/zludXaF+y1TH
	 +Q6hemfS7WD6eyqskenec210/G1EPb5Dr6UFbXS3iwAEHYQQyYt/InJ3rpo9hR4NqJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=H0TgqZH/+AVq2gj9OuPhoxc58pXYk1JzOKgj1HWPBy4=;
	b=oTsgYkS/S7funtKAbUhyxKFwrYSnH0/T5Pn38Kih88Opc05rKcHPrOT1LbkHjrtTisy0
	 4UcFIvXSH+twpF3Ru/OlYmA3cCTH172BrfvLzRE/gN7/+hwzVFEYdXplf+3Gg8iz2C3hy
	 lVhLZ3xrOhr6O1VdeQe7uGWkCUZkGJGmKcgJQRtCynYdeFnAr+Mg5/BpI3eomcngfH9+J
	 SAgGCxk9f0KK4wtK21+OFM/WPy8LmfZEmtxKL5f+v1rgFMDoKqwx/UqJPN2QD2v9HqapI
	 HKQ6BO9QHDTHf8IB6JHPuzJGj0o760aJd7E8AI5eTPGxwGGTsrsMhhQmCP1iZjQGMKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=mcH6x0Os;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08CA4606A32F
	for <linux-efi@vger.kernel.org>; Fri, 18 Dec 2026 05:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08CA4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=mcH6x0Os
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd84544573so11865145e9.0
        for <linux-efi@vger.kernel.org>; Thu, 17 Dec 2026 21:48:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797572906; cv=none;
        d=google.com; s=arc-20260327;
        b=KZ2PO+emzZlZtZd8jkXJn11gWYwY5/ZKxXTh19OFSzXVmBSPiZTbf6u+4A5ISyqor3
         Aoq+J5dx6FO2Lqra3KjssmORrWmynwbN+daKDd7BjQQYhHQ4R5yInmWkqA7Vri8jTKgB
         L1mbr8so2fte07Mm4eg5RI6lgiESKy6jPrA8ESkkB7s0M5YUBjcASnJ1BE7qKYM3PFsP
         33R6Bci0tlKX7e7+HcjMACzgbzq8GMYIlOTt4kgrP21D36IcXeN+SwrIthycXuhzbrdD
         a01bFr1q08z6x2RDxmsDEmJT3WMKfLjlyJY1sBLaRADtQ9/Lnluf1JlNa9Ei+mH9G2QO
         nMXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=H0TgqZH/+AVq2gj9OuPhoxc58pXYk1JzOKgj1HWPBy4=;
        fh=l0KmWrh2A2Wmxs74BkKkotv0Ic5xI0H/SVALZKy1qtQ=;
        b=E+DmtEgTwYcnLCajySurDBtK28usg6OzFEDgTRaYuH9zsSVuEzcuV6eybsE32mnn7h
         MUufKV6W+HhbQYA8R5CkD6CjREC3SiSPEcZFjHl9tPiCB4OmHRnJDI4ta+tC/YKiyTw6
         dqWuz5IRrhmNyBNYEqkKgbwoxh0boQfW9yuthqvHV1kRE1yngPhOgCW68E+YF7y4aEu/
         eakr4BJA83yn7tt4/+qwJHaU42DhM3ynRV13r3Th6PRlPtXa/lrVtNwL/d/iV3CE3PbQ
         xGJhvaydXQxhhkwGP0IVsgbFQ1OcQ8h6b4MHzegP1y+jHWO52i4hYZPUHA6OMC3Ssaeu
         xLTQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797572906; x=1798177706; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=H0TgqZH/+AVq2gj9OuPhoxc58pXYk1JzOKgj1HWPBy4=;
        b=mcH6x0OspciUKkSlh6GWq/zQUjkkeC/kFa40lhTJxUp+NpmmgeZ2Zg4PfI3BpAiOWk
         ZgSIbSZmcZz0h/snFphXrDycRb65J1M5QoLjrMqOieshKTTseVunF6if9OnDDKuGN1Cv
         c6pzEMVBFbRCXVbViZV1J325zmHtHgXl9a/o4WHzaKcFzIUnk8vFh47cQx6j5y8xphM1
         FK0ykyCNdFRUAyLC/f5yqP8DMcYrFwtAFjwAPlhVIViJjVcnqmmr8ddRSeHg90i2GlDq
         Qgkwilm2i29MVa/31yvR8VUD3I0SBPRGQtyjkfrRxvXGPrsI3mpUUNVJFmNfM9vWlvQU
         l6eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797572906; x=1798177706;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H0TgqZH/+AVq2gj9OuPhoxc58pXYk1JzOKgj1HWPBy4=;
        b=KlILZjh99vwwUjU4Dx6hFjxzMKc2P+B77lUPNI6Ln1iP9GysX+jU+QuM3kBletYbrQ
         GmF+ewIEwB0ev5bvwVlOphPzEIPj6rEwBE4OMA23Jdwckq1l30yMnLUWuNR6fpX7NmPs
         oXko/ug47XPjzWWNaxY+n3bj/8r+W/9SNJ3CDPjfYcpPBrHXUstLy76g6s7c5GxVPvEt
         AJ7w7+Yf+xOETOLGkqofDW0pJHje2RJDVHE8/oOCTsEs0lzYpU2SmivfBH/TQEmR4OWt
         kxRwedKDwBU3Gct8d51ScGk5YJ/6O42RM2GvhX1/le5mjqG8BU/TZEMhweMJzYdJ18al
         KTEg==
X-Forwarded-Encrypted: i=1; AL+hErHkVBKdlt1oSlwlL/VEKNTiASN65aox0sfb3IGcUUCAHUZzIyxxcTpaBWLyQ4YumHlcKeZ2XqYMFI4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0+rLx8jhQhJ8ycES0Ozan4m/rDmcuc7jep9QjtmL3ZKOi79An
	6mKZg9CC5cY/1D/tittJTqE415JJjiBDVWnCB6fGBV/Ycr6jXFUAdNFH9cEzPGfi+Wtpl/2SRug
	tUtenbIQV9OMzs/eK3m7GpUm36iKY9uyICDJxl8/RmA==
X-Gm-Gg: AZFdTZdZD6BuToZI8MLezQ6AFz/rtho2oT8j9kHitRfv8ILhRqk/jCxVAsCFaF59JPK
	57ZUEebbzRzrkOK3eOnqm9QnaqbqOIX6j7dy3zoRBjRTJ4DI/YkAeHrxlJRboiDuXPKuSpasD66
	KqBP6TeRG2iPAzpQBNYTQD7xmode63S3woZEK9f6U7hJogmMR7XtEjcoCOJyfN89ElY59LNQft3
	0rAlLDwBUzOp0yZzovjDEuqDuLw46CfkI1ZChuW5ZGKJ+rmGygiOnh6wc55wIHzifQ4aYCPviOE
	foxBHRJZ3aavBOAMduh8PSAwdTZGy2/cXGNVz6tZ+F580e0s9YRcEpv2kBiIbkpV30A1KRAY5ie
	okr0JCnzRgC98j5STSjgjou1s7qm2HjdgbAznLyyzvztKZLqM4osNK5B6UypWrta+FY+B4NG7YG
	Zrtk6QShTuEZ2Tud72aaiBuMItd8jHQJwCdRA1zO43PPcYFD4nuMJtgaBjIkaTJs64eBjH9fugn
	7Qjbg==
X-Received: by 2002:a05:600c:3f16:b0:4a1:fa27:df7c with SMTP id
 5b1f17b1804b1-4bd9e0fa802mr64974765e9.34.1797572906233; Thu, 17 Dec 2026
 21:48:26 -0800 (PST)
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260924073714.1650588-1-himanshu.chauhan@oss.qualcomm.com> <20260924073714.1650588-8-himanshu.chauhan@oss.qualcomm.com>
In-Reply-To: <20260924073714.1650588-8-himanshu.chauhan@oss.qualcomm.com>
From: Anup Patel <anup@brainfault.org>
Date: Fri, 18 Dec 2026 11:18:13 +0530
X-Gm-Features: Aa3M54qlzhUBurwzO2Exo4I7gpnDkDgcFH5klTpSWnBaodKZggUpd5eA1oRd5pk
Message-ID: <CAAhSdy2AxtRdQtgYv0AzBd21pfkxgDDf3OWeLap0rhgiFyyoAw@mail.gmail.com>
Subject: Re: [PATCH v5 7/9] riscv: Introduce HEST SSE notification handlers
To: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-acpi@vger.kernel.org, linux-efi@vger.kernel.org, 
	acpica-devel@lists.linux.dev, anup.patel@oss.qualcomm.com, ardb@kernel.org, 
	conor@kernel.org, james.morse@arm.com, lenb@kernel.org, palmer@dabbelt.com, 
	paul.walmsley@sifive.com, robert.moore@intel.com, sunilvl@oss.qualcomm.com, 
	tony.luck@intel.com, zhangzhanpeng.jasper@bytedance.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Sep 24, 2026 at 1:13=E2=80=AFPM Himanshu Chauhan
<himanshu.chauhan@oss.qualcomm.com> wrote:
>
> Add config option to enable SSE in APEI. When it is enabled, functions
> to register/unregister a ghes entry with SSE are avilable along with
> low and high priority event handers. If a SSE notification type is
> determined, a ghes common handler to handle an error event is registered.
>
> Signed-off-by: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
> ---
>  drivers/acpi/apei/Kconfig |  5 ++
>  drivers/acpi/apei/ghes.c  | 99 ++++++++++++++++++++++++++++++++++-----
>  2 files changed, 93 insertions(+), 11 deletions(-)
>
> diff --git a/drivers/acpi/apei/Kconfig b/drivers/acpi/apei/Kconfig
> index 428458c623f0..895a843d0e36 100644
> --- a/drivers/acpi/apei/Kconfig
> +++ b/drivers/acpi/apei/Kconfig
> @@ -46,6 +46,11 @@ config ACPI_APEI_SEA
>         depends on ARM64 && ACPI_APEI_GHES
>         default y
>
> +config ACPI_APEI_SSE
> +       bool
> +       depends on RISCV && RISCV_SBI_SSE && ACPI_APEI_GHES
> +       default y
> +
>  config ACPI_APEI_MEMORY_FAILURE
>         bool "APEI memory error recovering support"
>         depends on ACPI_APEI && MEMORY_FAILURE
> diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
> index fe10ab0e02f6..1a6d21f7992b 100644
> --- a/drivers/acpi/apei/ghes.c
> +++ b/drivers/acpi/apei/ghes.c
> @@ -17,6 +17,8 @@
>   *   Author: Huang Ying <ying.huang@intel.com>
>   */
>
> +#include <linux/err.h>
> +#include <linux/riscv_sbi_sse.h>
>  #include <linux/arm_sdei.h>
>  #include <linux/kernel.h>
>  #include <linux/moduleparam.h>
> @@ -100,6 +102,11 @@
>  #define FIX_APEI_GHES_SDEI_CRITICAL    __end_of_fixed_addresses
>  #endif
>
> +#ifndef CONFIG_RISCV_SBI_SSE
> +#define FIX_APEI_GHES_SSE_LOW_PRIORITY __end_of_fixed_addresses
> +#define FIX_APEI_GHES_SSE_HIGH_PRIORITY        __end_of_fixed_addresses
> +#endif
> +
>  static ATOMIC_NOTIFIER_HEAD(ghes_report_chain);
>
>  static inline bool is_hest_type_generic_v2(struct ghes *ghes)
> @@ -1682,6 +1689,63 @@ static int apei_sdei_unregister_ghes(struct ghes *=
ghes)
>         return sdei_unregister_ghes(ghes);
>  }
>
> +#if defined(CONFIG_ACPI_APEI_SSE)
> +/* SSE Handlers */
> +static int __ghes_sse_callback(struct ghes *ghes,
> +                              enum fixed_addresses fixmap_idx)
> +{
> +       if (!ghes_in_nmi_queue_one_entry(ghes, fixmap_idx)) {
> +               irq_work_queue(&ghes_proc_irq_work);
> +
> +               return 0;
> +       }
> +
> +       return -ENOENT;
> +}
> +
> +/* Low priority */
> +static int ghes_sse_lo_callback(u32 event_num, void *arg, struct pt_regs=
 *regs)
> +{
> +       static DEFINE_RAW_SPINLOCK(ghes_notify_lock_sse_lo);
> +       struct ghes *ghes =3D arg;
> +       int err;
> +
> +       raw_spin_lock(&ghes_notify_lock_sse_lo);
> +       err =3D __ghes_sse_callback(ghes, FIX_APEI_GHES_SSE_LOW_PRIORITY)=
;
> +       raw_spin_unlock(&ghes_notify_lock_sse_lo);
> +
> +       return err;
> +}
> +
> +/* High priority */
> +static int ghes_sse_hi_callback(u32 event_num, void *arg, struct pt_regs=
 *regs)
> +{
> +       static DEFINE_RAW_SPINLOCK(ghes_notify_lock_sse_hi);
> +       struct ghes *ghes =3D arg;
> +       int err;
> +
> +       raw_spin_lock(&ghes_notify_lock_sse_hi);
> +       err =3D __ghes_sse_callback(ghes, FIX_APEI_GHES_SSE_HIGH_PRIORITY=
);
> +       raw_spin_unlock(&ghes_notify_lock_sse_hi);
> +
> +       return err;
> +}
> +
> +static int apei_sse_register_ghes(struct ghes *ghes)
> +{
> +       return sse_register_ghes(ghes, ghes_sse_lo_callback,
> +                                ghes_sse_hi_callback);
> +}
> +
> +static int apei_sse_unregister_ghes(struct ghes *ghes)
> +{
> +       return sse_unregister_ghes(ghes);
> +}
> +#else /* CONFIG_ACPI_APEI_SSE */
> +static int apei_sse_register_ghes(struct ghes *ghes) { return -EOPNOTSUP=
P; }
> +static int apei_sse_unregister_ghes(struct ghes *ghes) { return -EOPNOTS=
UPP; }
> +#endif
> +
>  static int ghes_probe(struct platform_device *ghes_dev)
>  {
>         struct acpi_hest_generic *generic;
> @@ -1728,6 +1792,14 @@ static int ghes_probe(struct platform_device *ghes=
_dev)
>                 pr_warn(GHES_PFX "Generic hardware error source: %d notif=
ied via local interrupt is not supported!\n",
>                         generic->header.source_id);
>                 goto err;
> +       case ACPI_HEST_NOTIFY_SSE:
> +               if (!IS_ENABLED(CONFIG_ACPI_APEI_SSE)) {
> +                       pr_warn(GHES_PFX "Generic hardware error source: =
%d notified via SSE is not supported\n",
> +                               generic->header.source_id);
> +                       rc =3D -EOPNOTSUPP;
> +                       goto err;
> +               }
> +               break;
>         default:
>                 pr_warn(FW_WARN GHES_PFX "Unknown notification type: %u f=
or generic hardware error source: %d\n",
>                         generic->notify.type, generic->header.source_id);
> @@ -1795,6 +1867,17 @@ static int ghes_probe(struct platform_device *ghes=
_dev)
>                 if (rc)
>                         goto err;
>                 break;
> +
> +       case ACPI_HEST_NOTIFY_SSE:
> +               rc =3D apei_sse_register_ghes(ghes);
> +               if (rc) {
> +                       pr_err(GHES_PFX "Failed to register for SSE notif=
ication on vector %d\n",
> +                              generic->notify.vector);
> +                       goto err;
> +               }
> +               pr_err(GHES_PFX "Registered SSE notification on vector %d=
\n",
> +                      generic->notify.vector);

I had mentioned on your previous version to replace this pr_err()
to pr_info() or pr_debug().

> +               break;
>         default:
>                 BUG();
>         }
> @@ -1824,7 +1907,6 @@ static int ghes_probe(struct platform_device *ghes_=
dev)
>
>  static void ghes_remove(struct platform_device *ghes_dev)
>  {
> -       int rc;
>         struct ghes *ghes;
>         struct acpi_hest_generic *generic;
>
> @@ -1858,16 +1940,11 @@ static void ghes_remove(struct platform_device *g=
hes_dev)
>                 ghes_nmi_remove(ghes);
>                 break;
>         case ACPI_HEST_NOTIFY_SOFTWARE_DELEGATED:
> -               rc =3D apei_sdei_unregister_ghes(ghes);
> -               if (rc) {
> -                       /*
> -                        * Returning early results in a resource leak, bu=
t we're
> -                        * only here if stopping the hardware failed.
> -                        */
> -                       dev_err(&ghes_dev->dev, "Failed to unregister ghe=
s (%pe)\n",
> -                               ERR_PTR(rc));
> -                       return;
> -               }
> +               apei_sdei_unregister_ghes(ghes);
> +               break;
> +
> +       case ACPI_HEST_NOTIFY_SSE:
> +               apei_sse_unregister_ghes(ghes);
>                 break;
>         default:
>                 BUG();
> --
> 2.43.0
>
>

Regards,
Anup
