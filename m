Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671707;
	b=fTmKgSr56tkNJ4DMoE61nKrOo7Cm+TOJEx5ZizoudnznjoSOOvDC5AZPk23i0tbp9LHC
	 +g5kdpGQKbh9q33nIJ3f6HVizGAgIXA1QbrPdb21MYxTCqnPcEekT1PzdL4vLKGfJB1a2
	 r1jHp87tZCWC+V+BohBWpvyQa77/ON69nhxZwXvSvhN0IEKojDGaj+3UxlJ6sFwMIOVf3
	 hPvQoTvo4xSH7Ndb0jt0gGvZmpRafZ6UIwLoGo0772175e3QH2nlJnhiL8o8hyd8D/Yo9
	 DhNhT1kElVSQe9tBHU+rHYz5+0NUMzfQxmeAXhWzwWncbOVVNXi3KjMOugJ1iKrxUlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
	b=awMSdpHJHgNHx2JXNdoNTLtSPElqW9S4EnV8v6KgHyjl1uHfySrLTW2PtbVxlvFJ8Gbd
	 ZX0TGoeNc1nCRORf9ZdNLc2twuItpMHd3FhzWgmNk0rsNPQ+yTF17RMTifODPGh7pN3IX
	 vK8TT8ApFi6prG6+e1xrl/WeBoNbNMr4Rt0SLmNdgoBN3Tz9OkUlp/a3ZSTIYEHDoZza+
	 he1Vh9p1l/hbAzSAAK086e+H1aogpH9vTg/BK219iProUNRIMZOHYFvYZptx+DxhSnN5v
	 cRhcmEFYEUA6Ln34wNYYl6zMzksK+N5tBMFAUUHcsNrLbStNyap9rr6NpReTi1B2qTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o6wgOoMp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6628606A682
	for <linux-efi@vger.kernel.org>; Mon,  7 Dec 2026 19:28:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6628606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o6wgOoMp
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55c7445cf85so40141cf.1
        for <linux-efi@vger.kernel.org>; Mon, 07 Dec 2026 11:28:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671706; cv=none;
        d=google.com; s=arc-20260327;
        b=MIHSV45ZiBKyhfWvh5lBrz67FOVQ4UtiL4RplWOtsE8R2Cwxnf8qmwdmN6pgwW2pxz
         /gBAoFYQkJYQK3njaQPZG9Z1/26OAc+q+/M3NUNj4UbmgvFh/PIFvf1p6Hq1NmsPuVm9
         hROT+6c8TrvxX7EwF4CvN/yy142LUPCUdYNxPDfdRtHgViROkkgiO5pgrEZvDaXShsif
         POF2TehIzKASivsLAuy1O9y+wrC2B0pNlVVFKiTRCNGKTJwX2GouS8WOmHtNCKFfJ/9p
         OjMRggygBDDMFXpAp0lq7NyTciK1WA5WVhQ4JgqdFZ9MH2KxTdvKI+qH25vFhpV6H7F3
         hRyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
        fh=bUbJ3T37izD8SSZcXiaWMZ1s3ll+/ZRpw+oi6axjDMM=;
        b=HwCdJOw9O67qY5HMZfE3TzUe/0lFS9X4LVSedPN2CtjpJC0ylGiqOEigACYb12xnkZ
         s3n56A1WuqFbfTEGQCdYug9E+Ewnmq3QiZCtvvFDg41+tHt9v59vWGdp5bY4/iMpqTIW
         pJ+61MJI+yiCPZPG2RO+y2DgzwUWKbgHv36c5yh/aIh06GKOrV4Pvd/CezJdf73lpnpZ
         fciIJbksMavxyy6cE+LwJZFVLp0HOKEG2NSocGr3iJ2gVYfmC3Ym7HkKl6DhiUA3XQ6P
         LVa1II3kexXBALOqt1eLWSqb/Dy+lBwYJS997X67NPIPbT2eFGb86sbZRoTwhiRdcvGc
         n9ew==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671706; x=1797276506; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
        b=o6wgOoMpltFRv3LoCiXr23etMuYRx2tH/bCSu5I4seXvVxzf9eufD6JK9IA60isYw5
         PKl9NHdwWL5X21c4ETu6YiEAdzPJPK+vm1jd62DbO9hBKxU+mNOM7oOfA0wE9hnscP1Y
         aXr9BARJ+hSiyXcnIyVKhLNNy05GGlasmyO6Q87yKgE+XF37S7VfsYH1zLfHRysRKLjD
         YFhlurGIQaupkkVkBo5MJcAmAzkbWzXpZpC/zU3MAqM+0qcb+J4/WtxLDcCeuvgF62TZ
         QSs1+LGtOqFWa77KygC0IA8MOHajPg5/WTn7m1UQqdUjR3wePR1k94zTDeeteZxRcOJf
         rlKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671706; x=1797276506;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
        b=Ck3bQLehFIkIYubmfw5itjbf/LVGIUWL4vIyio9ud9kCd0S/ZArTt1zfLTnFzTE+XL
         Y88ozsF9dXVufx5kist1DksyQkD7Ql5QI+jD9KAWBikZL2pZg62HjVJvvvzZXzOsJUR1
         74iOq0h6IYyISoPVrxL0aLsdGs2xmPKVbTheEF9LM/izHuRay/dCq4+RLCnAcLqFuq8k
         QnJ0kHj3uYhIus4q8UJwp1+QQePGgOADqiTWHl02gC1VuEeiFQGtvy7YvmrT/ZR9j7VE
         MlxGkUE/TeiEyb4y6PYYMLHQAh27/chvcTHvv6odC51ZApAov2TsVd6TcmGESPSbRDM0
         5N7g==
X-Forwarded-Encrypted: i=1; AL+hErF8qCi0gmwuDu+c/mywWNGX++R/3xvb+KF9a5P6TB0THbyOKKoCI3bxwHpKsIh70lURAR6Su9PQ47Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z/hYq5nOL/dziCQcwwOlJlFdiAkZ/2yeqzlAgLM/18zab8qSS/6
	NlVWBRkeUZzL51o0DlmARCcIByswfBNaV2DQvd36uymltf2T2pSCOkumCnVI3Msw8gSfYFz3LwW
	Zb/Qz94OxyoUVPGvIU/W5yKQoQaBsxldCe8/KfEYZ
X-Gm-Gg: AZFdTZfsau47WRr/M62lG1MXegH24l82qrO8uOOVLtX48OtATpp4BzZ6Sdj43lT9q2J
	9ToRUUgKzRuJjuU7ApT8PNrZGUZhs+QFIjfxSO8dIo3kQyA/yibnvdSediY+TqxJt3O6f0kcx4p
	biqXv4XxQFYjazdw3HM221nOm6m8vwGmGt0AW3Bb6D3pXpHw9iQoYKFcAWPApAmGeoeEzVUZicI
	+5Ux0gQYjwSeTtFWFmmh06Tn48/9+yF983dTlQhlYQDLQ/wKbBw1q2qYedkM7Q7pSU57Pl5MAi4
	IAYYirtCzWtUo+m3L/uRBLVPsm/tvN5GxyOy0QUaPC92lkk/mqslkh3iDX2Z2lCRhXt5remx3iN
	6efUgbv9NF/S2sth9PpoYV43IvVzr4V/skM9tp9Prje6xwoL4yK6btuRJmf3eCDRN/RY=
X-Received: by 2002:a05:622a:2296:b0:55e:36d6:d6b9 with SMTP id
 d75a77b69052e-55e68483cd7mr1143231cf.19.1796671704616; Mon, 07 Dec 2026
 11:28:24 -0800 (PST)
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261125061523.1540234-4-irogers@google.com>
 <b3e99b3a-7dd6-4e3a-97a8-3011a5f52569@linux.ibm.com>
In-Reply-To: <b3e99b3a-7dd6-4e3a-97a8-3011a5f52569@linux.ibm.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:28:13 -0800
X-Gm-Features: Aa3M54qddSI3Xt718PDgz5ff_qhDTmeIoBJFm-jUIim0sqbhphadTqwTe37zHEo
Message-ID: <CAP-5=fW=j3dchKMc3bC80FzKseLsLsTWKVJNXP3WkeXHdySyKg@mail.gmail.com>
Subject: Re: [RFC PATCH v2 03/30] unwind_user: Support Minimal DWARF CFI
 user-space unwinding
To: Jens Remus <jremus@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, jpoimboe@kernel.org, rostedt@goodmis.org, 
	peterz@infradead.org, mingo@redhat.com, tglx@kernel.org, bp@alien8.de, 
	dave.hansen@linux.intel.com, x86@kernel.org, catalin.marinas@arm.com, 
	will@kernel.org, mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, acme@kernel.org, namhyung@kernel.org, 
	linux-perf-users@vger.kernel.org, mhiramat@kernel.org, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org, 
	nathan@kernel.org, llvm@lists.linux.dev, nsc@kernel.org, 
	linux-kbuild@vger.kernel.org, ojeda@kernel.org, 
	rust-for-linux@vger.kernel.org, ardb@kernel.org, linux-efi@vger.kernel.org, 
	maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, indu.bhagat@oracle.com, wnliu@google.com, 
	dylanbhatch@google.com
Content-Type: text/plain; charset="UTF-8"

On Fri, Nov 27, 2026 at 7:45 AM Jens Remus <jremus@linux.ibm.com> wrote:
>
> > + * @use_fp: True if the CFA base register is FP rather than SP.
> > + * @cfa_indirect: True if the computed CFA address must be dereferenced once in
> > + *                user memory (DRAP or signal trampoline frame).
> > + * @sp_from_cfa: True if saved SP is located at *(cfa + @sp_off) (e.g. vdso32
> > + *               sigreturn frame where CFA points at sigcontext).
> > + * @fp_from_fp: True if saved FP is located at *(state->fp + @fp_off).
> > + * @fp_from_sp: True if saved FP is located at *(old_sp + @fp_off).
> > + * @ra_from_sp: True if saved RA is located at *(old_sp + @ra_off).
> > + * @ra_from_reg: True if RA is still in @state->ra rather than on the stack.
>
> This flag soup is confusing.  For s390 support I would need to add the
> following to support DW_CFA_register, which would make it even worse:
>
>  * @sp_reg: DWARF register number containing the saved SP when if @sp_from_reg
>             is true.
>  * @fp_reg: DWARF register number containing the saved FP when if @fp_from_reg
>             is true.
>  * @ra_reg: DWARF register number containing the saved RA when if @ra_from_reg
>             is true.
>  * @sp_from_reg: True if saved SP is located in @sp_reg.
>  * @fp_from_reg: True if saved FP is located in @fp_reg.
>  * @ra_from_reg: True if saved RA is located in @ra_reg.
>
> Wouldn't it be preferable to use something more similar to struct
> dwarf_cfi_row?
>
>   cfa_rule: UNDEFINED, SP, FP, SP_INDIRECT, FP_INDIRECT, REGISTER
>   cfa_reg
>   cfa_off
>
>   {sp|fp|ra}_rule: SAME, OFFSET, SP_OFFSET, FP_OFFSET, VAL_OFFSET,
>                    REGISTER, UNDEFINED
>   {sp|fp|ra}_reg
>   {sp|fp|ra}_off

Completely agreed -- replacing the boolean flags with explicit rule
enums made both struct unwind_user_frame and kernel/unwind/user.c much
cleaner and easier to follow.

In RFC v3, struct unwind_user_frame now uses enum unwind_user_cfa_rule
(UNDEFINED, SP, FP, SP_INDIRECT, FP_INDIRECT, REGISTER) and enum
unwind_user_reg_rule (SAME, OFFSET, SP_OFFSET, FP_OFFSET, VAL_OFFSET,
REGISTER, UNDEFINED) with {cfa,sp,fp,ra}_reg and {cfa,sp,fp,ra}_off,
directly mirroring struct dwarf_cfi_row. I also updated the
ARCH_INIT_USER_FP_FRAME() definitions across x86, arm64, and riscv, and
updated the @cfa_off kernel-doc comment as you suggested.

Thanks,
Ian
