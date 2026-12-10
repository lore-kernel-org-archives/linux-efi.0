Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916608;
	b=SQJQSBMJ1K9RjoRIZmfM277pUDE4F6KDp7Kq/kcjZaevGlL1las2f0WuM2xPVcA3hGnD
	 OPdjNaovwot6GusnGaZw/jmI5EZRDCEnXY+lnTNeeDQrgiu5tJ+mmbM1L/tKttw6uujPV
	 UpcQoqFZkHa7rx4a3n2F8CGIrGj31dCd/22sG5X9cq17qMAyOAn/H55vpCOS+epwjYLkI
	 +sqnO0/brGE6EMDiobg+Ig9O8rA5r58DwotxBPFuDv2lS90KUQX4Ygrq3Ph+c6xSdZDYM
	 Rbwaod8Xalwl42XUEvt8iIIkB9MD2oJjkZ+Z62SC8pHPBwk6vBJcB8chrb6eX+xcz/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=/1Zfkcy9VbvevQMIxN5S3PMMjMgbZUqfbwfLAe2myrg=;
	b=sqq3TPVTNAtanEK4IiReb/pIciyevNRPx2hVz1ezDISD1sBiE5kI4APXWSbPAQKRFjab
	 KhyupZopR9tNoIRh0NtT0kwFH0zBI1xDsU+CpXnChcq4CNC+3zFFrvSu8U4ZftH80ixrC
	 sWKc1HLGuzhBST1bPdffVLWbeWr4xPOMRf9trop/lkZ5LQ19C3CE62yeUc5jZTl6QKTXy
	 WE26cWSPhOeY4qupXDJluCxFWWhpv5cpmUMQxnLqUGAMam7k61x8q7uFueFJbwQpF5c/0
	 /D7VFsPr4/YiTP04gQMaFaaPJNjEBqTRFW8JrYoQpeK1hK/189k6YGOEP8qD3pUl8PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=NmsZwheX;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75A07606A327
	for <linux-efi@vger.kernel.org>; Thu, 10 Dec 2026 15:30:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75A07606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=NmsZwheX
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a42b34e930so1954509f8f.2
        for <linux-efi@vger.kernel.org>; Thu, 10 Dec 2026 07:30:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796916606; x=1797521406; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/1Zfkcy9VbvevQMIxN5S3PMMjMgbZUqfbwfLAe2myrg=;
        b=NmsZwheX+aFIp42hMrOz8d4wSE2jWhWOZfKQpTbqEPFuFtHH7oA4IIYzE051RDX1TR
         L27NBKXdOAP0B9o4JO0Db+S1QZhlHoXEgd2lWgU7RM6E1h6DC5VXtllDAvqe0ndikKBN
         tLmt6Z+mKQHiH+KgjHUyQcG7afl6QM9DPif011Qx2+F7gwxqJPh1m2AuornSAiJYwxDv
         NeVaP8IvD060yp/2gCtHWeCts6u1PApybdrpRI/Pw5FyPRiOwLAN7mh8avGz3cgxrX2X
         fCOG5p7VyYivlEf7MlCYX/QtR4Ngs+jBIedxMawmXEN93y8R/mQVwBg9qalwiPYCAA6X
         oQJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916606; x=1797521406;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/1Zfkcy9VbvevQMIxN5S3PMMjMgbZUqfbwfLAe2myrg=;
        b=tvGo+pXZHqft+t9mSMiYEt9jeCXWI00q8PEcTSuYvA5jRv+qCEeCeypJwvzUK8J67P
         MYEVtHUVnO/f4CvjUGcnOHbGdN5pf9C4X4gpRcEs6qpCJA0zSS8QBxKKhODpbwIojRTm
         4RS2gKy+D98jlP4Uex/mxq4Obsiwc+Vd+4NWenYaGRdoFsTVc59FFLsX9WW8AO6EDQyS
         Ww46weWZJanvdl5Tx6ME1voeg4XGGVpzqvzYcspxKFL7AZSUjfcvPB4R51qCZ82CsYd/
         1/qHVxBmFYzqsoToccemlnKu3cK4jVRV4ZiUBWgMIdkEMNePx5fX0RYUdVkyHQHwdruZ
         028A==
X-Forwarded-Encrypted: i=1; AL+hErF7nTkuXeJC2Umqs8hgJAEbHdBAJE2X39tF+InMFKlZDMWY28pyOpissYBb7yRvUFtrqn1NT58yOeY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhv3EDpbAalwgZlPkT9kfZ1TiZPKL2rcy+Z6z+uD5YuxPSxcAa
	2XKGStaxJx3ic5MEvjL83wuWPEHO9CEyS7y4EmaCpANTfA7k5DX1Rjmd0DvbkBog/Ws=
X-Gm-Gg: AZFdTZdBRmhLmMGDVT6w10eqrZOIl8j3liT3YNr7kr1gCH4FYXY513h1rufISgxakTq
	6iIrBKdFFx7uH1OWx8Qngz54CEIU2colc9XmEKR9Wea08m3UkQdCrjkoHX+DQe0VVWheLCBvpaR
	Rn/1fWmSJ0Qeovmx/7oT+LlmoQZZ5bCcsp4TKqhVawg4Uv691wlephNtc1MfUZA+MHJSEEVfpls
	d3paCmFJw2mBeiEuGApAF0rWFZnCcZHAMyArpE+EAPozbabcHsD2GfkT5kX64TtjDYSVl/+DwQN
	Dyl8gOB2CPSftNxhkDmxzqbgIIOI0PZH4QxWvJJczL7YtPh/RnMLQCdsu6iExMkf3KTxYVErubg
	Z4gPMzIkEl0xXQ2lEeQr9t/OL3IB3ysmPg6XuF9i6qcqO/taHFvnKl7NWNNHvsuFpofE6e3ILl2
	S6A1w7/AC6iwW7OftQVKoB5QKSSX10GoXKC9qrfyZKVltXGDImk3PnWSuUNFi6d0Q1l1L1Ghe03
	9GO2vN6jw3c/CxJTch4CZYYz3kf3MDRWncQm70B2ce7Tw+QNyS/HctiQb4wn4dxF9QfrbHAL0Vh
	+bzXL2GBWCZFMYR4VitDoR4/2iQ/gH7VlsWCBhp/Ra7zX292lT6vlSpnJjxwCf1u
X-Received: by 2002:a05:6000:2999:10b0:4b7:8363:682 with SMTP id ffacd0b85a97d-4e04adeb2a8mr8545692f8f.16.1796916605734;
        Thu, 10 Dec 2026 07:30:05 -0800 (PST)
Received: from localhost (109-81-27-207.rct.o2.cz. [109.81.27.207])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be63ddsm11204943f8f.19.2026.12.10.07.30.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:30:05 -0800 (PST)
Date: Thu, 10 Dec 2026 16:30:04 +0100
From: Michal Hocko <mhocko@suse.com>
To: Chris Mason <mason@kernel.org>
Cc: akpm@linux-foundation.org, david@kernel.org, ljs@kernel.org,
	linux-mm@kvack.org, liam@infradead.org, vbabka@kernel.org,
	rppt@kernel.org, surenb@google.com, jannh@google.com,
	pfalcato@suse.de, shakeel.butt@linux.dev, oleg@redhat.com,
	kees@kernel.org, peterz@infradead.org, mingo@redhat.com,
	juri.lelli@redhat.com, vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com,
	mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com,
	tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com,
	x86@kernel.org, hpa@zytor.com, ning.sun@intel.com, ardb@kernel.org,
	ilias.apalodimas@linaro.org, tboot-devel@lists.sourceforge.net,
	linux-efi@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm: make mm_count an atomic_long_t
Message-ID: <axrFfMK91_KV0HZm@tiehlicka>
References: <20261209214808.21440-1-mason@kernel.org>
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209214808.21440-1-mason@kernel.org>

On Wed 09-12-26 17:00:14, Chris Mason wrote:
> Once an mm_struct has more than 2^32 references, mmdrop() frees it
> while it's still in use.
> 
> mm_count is a 32-bit atomic_t that mmgrab() doesn't check for overflow.
> Files like /proc/<pid>/mem hold a reference to the mm while open:
> 
>     open 2^32 such files
>       proc_mem_open()
>         mmgrab()               /* mm_count wraps back to 1 */
>     close one of them
>       mem_release()
>         mmdrop()               /* mm_count drops to 0 */
>           __mmdrop()           /* frees the mm while it's in use */
> 
> The fix used here is to widen mm_count to 64 bits on 64-bit kernels.
> 
> Fixes: 6d08f2c71397 ("proc: make sure mem_open() doesn't pin the target's memory")
> Signed-off-by: Chris Mason <mason@kernel.org>

Acked-by: Michal Hocko <mhocko@suse.com>

> ---
> This is an AI generated fix, on top of v7.4-rc6.
> 
>  arch/x86/kernel/tboot.c    | 2 +-
>  drivers/firmware/efi/efi.c | 2 +-
>  fs/proc/task_nommu.c       | 4 ++--
>  include/linux/mm_types.h   | 5 ++++-
>  include/linux/sched/mm.h   | 8 ++++----
>  kernel/fork.c              | 2 +-
>  mm/debug.c                 | 4 ++--
>  mm/init-mm.c               | 2 +-
>  mm/mmap_lock.c             | 2 +-
>  mm/mmu_notifier.c          | 4 ++--
>  10 files changed, 19 insertions(+), 16 deletions(-)
> 
> diff --git a/arch/x86/kernel/tboot.c b/arch/x86/kernel/tboot.c
> index 46b8f1f16676e..f60bf3a606c70 100644
> --- a/arch/x86/kernel/tboot.c
> +++ b/arch/x86/kernel/tboot.c
> @@ -98,7 +98,7 @@ static struct mm_struct tboot_mm = {
>  	.mm_mt          = MTREE_INIT_EXT(mm_mt, MM_MT_FLAGS, tboot_mm.mmap_lock),
>  	.pgd            = swapper_pg_dir,
>  	.mm_users       = ATOMIC_INIT(2),
> -	.mm_count       = ATOMIC_INIT(1),
> +	.mm_count       = ATOMIC_LONG_INIT(1),
>  	.write_protect_seq = SEQCNT_ZERO(tboot_mm.write_protect_seq),
>  	MMAP_LOCK_INITIALIZER(init_mm)
>  	.page_table_lock =  __SPIN_LOCK_UNLOCKED(init_mm.page_table_lock),
> diff --git a/drivers/firmware/efi/efi.c b/drivers/firmware/efi/efi.c
> index 355d4cb0404e6..40c4df39a28be 100644
> --- a/drivers/firmware/efi/efi.c
> +++ b/drivers/firmware/efi/efi.c
> @@ -62,7 +62,7 @@ extern unsigned long primary_display_table;
>  struct mm_struct efi_mm = {
>  	.mm_mt			= MTREE_INIT_EXT(mm_mt, MM_MT_FLAGS, efi_mm.mmap_lock),
>  	.mm_users		= ATOMIC_INIT(2),
> -	.mm_count		= ATOMIC_INIT(1),
> +	.mm_count		= ATOMIC_LONG_INIT(1),
>  	.write_protect_seq      = SEQCNT_ZERO(efi_mm.write_protect_seq),
>  	MMAP_LOCK_INITIALIZER(efi_mm)
>  	.page_table_lock	= __SPIN_LOCK_UNLOCKED(efi_mm.page_table_lock),
> diff --git a/fs/proc/task_nommu.c b/fs/proc/task_nommu.c
> index d362919f4f688..6873040da5bac 100644
> --- a/fs/proc/task_nommu.c
> +++ b/fs/proc/task_nommu.c
> @@ -37,7 +37,7 @@ void task_mem(struct seq_file *m, struct mm_struct *mm)
>  			size = vma->vm_end - vma->vm_start;
>  		}
>  
> -		if (atomic_read(&mm->mm_count) > 1 ||
> +		if (atomic_long_read(&mm->mm_count) > 1 ||
>  		    is_nommu_shared_mapping(vma->vm_flags)) {
>  			sbytes += size;
>  		} else {
> @@ -47,7 +47,7 @@ void task_mem(struct seq_file *m, struct mm_struct *mm)
>  		}
>  	}
>  
> -	if (atomic_read(&mm->mm_count) > 1)
> +	if (atomic_long_read(&mm->mm_count) > 1)
>  		sbytes += kobjsize(mm);
>  	else
>  		bytes += kobjsize(mm);
> diff --git a/include/linux/mm_types.h b/include/linux/mm_types.h
> index 1ed35d258d2e3..8bed6e47bd1dc 100644
> --- a/include/linux/mm_types.h
> +++ b/include/linux/mm_types.h
> @@ -1224,8 +1224,11 @@ struct mm_struct {
>  			 *
>  			 * Use mmgrab()/mmdrop() to modify. When this drops to
>  			 * 0, the &struct mm_struct is freed.
> +			 *
> +			 * User space can take more references than fit in an
> +			 * int, for example by opening files in /proc/<pid>/.
>  			 */
> -			atomic_t mm_count;
> +			atomic_long_t mm_count;
>  		} ____cacheline_aligned_in_smp;
>  
>  		struct maple_tree mm_mt;
> diff --git a/include/linux/sched/mm.h b/include/linux/sched/mm.h
> index d7c6a942aa7e0..2e5ca2b4d61b4 100644
> --- a/include/linux/sched/mm.h
> +++ b/include/linux/sched/mm.h
> @@ -34,7 +34,7 @@ extern struct mm_struct *mm_alloc(void);
>   */
>  static inline void mmgrab(struct mm_struct *mm)
>  {
> -	atomic_inc(&mm->mm_count);
> +	atomic_long_inc(&mm->mm_count);
>  }
>  
>  static inline void smp_mb__after_mmgrab(void)
> @@ -47,11 +47,11 @@ extern void __mmdrop(struct mm_struct *mm);
>  static inline void mmdrop(struct mm_struct *mm)
>  {
>  	/*
> -	 * The implicit full barrier implied by atomic_dec_and_test() is
> +	 * The implicit full barrier implied by atomic_long_dec_and_test() is
>  	 * required by the membarrier system call before returning to
>  	 * user-space, after storing to rq->curr.
>  	 */
> -	if (unlikely(atomic_dec_and_test(&mm->mm_count)))
> +	if (unlikely(atomic_long_dec_and_test(&mm->mm_count)))
>  		__mmdrop(mm);
>  }
>  
> @@ -74,7 +74,7 @@ static inline void __mmdrop_delayed(struct rcu_head *rhp)
>  static inline void mmdrop_sched(struct mm_struct *mm)
>  {
>  	/* Provides a full memory barrier. See mmdrop() */
> -	if (atomic_dec_and_test(&mm->mm_count))
> +	if (atomic_long_dec_and_test(&mm->mm_count))
>  		call_rcu(&mm->delayed_drop, __mmdrop_delayed);
>  }
>  #else
> diff --git a/kernel/fork.c b/kernel/fork.c
> index 6d7ca36f26117..e49df08f2d133 100644
> --- a/kernel/fork.c
> +++ b/kernel/fork.c
> @@ -1076,7 +1076,7 @@ static struct mm_struct *mm_init(struct mm_struct *mm, struct task_struct *p)
>  	mt_init_flags(&mm->mm_mt, MM_MT_FLAGS);
>  	mt_set_external_lock(&mm->mm_mt, &mm->mmap_lock);
>  	atomic_set(&mm->mm_users, 1);
> -	atomic_set(&mm->mm_count, 1);
> +	atomic_long_set(&mm->mm_count, 1);
>  	seqcount_init(&mm->write_protect_seq);
>  	mmap_init_lock(mm);
>  	INIT_LIST_HEAD(&mm->mmlist);
> diff --git a/mm/debug.c b/mm/debug.c
> index 655e6bcc0e8d9..d000878154fec 100644
> --- a/mm/debug.c
> +++ b/mm/debug.c
> @@ -172,7 +172,7 @@ void dump_mm(const struct mm_struct *mm)
>  {
>  	pr_emerg("mm %px task_size %lu\n"
>  		"mmap_base %lu mmap_legacy_base %lu\n"
> -		"pgd %px mm_users %d mm_count %d pgtables_bytes %lu map_count %d\n"
> +		"pgd %px mm_users %d mm_count %ld pgtables_bytes %lu map_count %d\n"
>  		"hiwater_rss %lx hiwater_vm %lx total_vm %lx locked_vm %lx\n"
>  		"pinned_vm %llx data_vm %lx exec_vm %lx stack_vm %lx\n"
>  		"start_code %lx end_code %lx start_data %lx end_data %lx\n"
> @@ -198,7 +198,7 @@ void dump_mm(const struct mm_struct *mm)
>  		mm, mm->task_size,
>  		mm->mmap_base, mm->mmap_legacy_base,
>  		mm->pgd, atomic_read(&mm->mm_users),
> -		atomic_read(&mm->mm_count),
> +		atomic_long_read(&mm->mm_count),
>  		mm_pgtables_bytes(mm),
>  		mm->map_count,
>  		mm->hiwater_rss, mm->hiwater_vm, mm->total_vm, mm->locked_vm,
> diff --git a/mm/init-mm.c b/mm/init-mm.c
> index a1bb2c2d0284a..c48d3b1b0af65 100644
> --- a/mm/init-mm.c
> +++ b/mm/init-mm.c
> @@ -33,7 +33,7 @@ struct mm_struct init_mm = {
>  	.mm_mt		= MTREE_INIT_EXT(mm_mt, MM_MT_FLAGS, init_mm.mmap_lock),
>  	.pgd		= swapper_pg_dir,
>  	.mm_users	= ATOMIC_INIT(2),
> -	.mm_count	= ATOMIC_INIT(1),
> +	.mm_count	= ATOMIC_LONG_INIT(1),
>  	.write_protect_seq = SEQCNT_ZERO(init_mm.write_protect_seq),
>  	MMAP_LOCK_INITIALIZER(init_mm)
>  	.page_table_lock =  __SPIN_LOCK_UNLOCKED(init_mm.page_table_lock),
> diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
> index 9f2c66df0a896..e569dfa2f8f21 100644
> --- a/mm/mmap_lock.c
> +++ b/mm/mmap_lock.c
> @@ -569,7 +569,7 @@ static void mmdrop_async_fn(struct work_struct *work)
>  
>  void mmdrop_async(struct mm_struct *mm)
>  {
> -	if (unlikely(atomic_dec_and_test(&mm->mm_count))) {
> +	if (unlikely(atomic_long_dec_and_test(&mm->mm_count))) {
>  		INIT_WORK(&mm->async_put_work, mmdrop_async_fn);
>  		schedule_work(&mm->async_put_work);
>  	}
> diff --git a/mm/mmu_notifier.c b/mm/mmu_notifier.c
> index a7bae5de5fedc..dbd179630bc86 100644
> --- a/mm/mmu_notifier.c
> +++ b/mm/mmu_notifier.c
> @@ -852,7 +852,7 @@ void __mmu_notifier_subscriptions_destroy(struct mm_struct *mm)
>  void mmu_notifier_unregister(struct mmu_notifier *subscription,
>  			     struct mm_struct *mm)
>  {
> -	BUG_ON(atomic_read(&mm->mm_count) <= 0);
> +	BUG_ON(atomic_long_read(&mm->mm_count) <= 0);
>  
>  	if (!hlist_unhashed(&subscription->hlist)) {
>  		/*
> @@ -885,7 +885,7 @@ void mmu_notifier_unregister(struct mmu_notifier *subscription,
>  	 */
>  	synchronize_srcu(&srcu);
>  
> -	BUG_ON(atomic_read(&mm->mm_count) <= 0);
> +	BUG_ON(atomic_long_read(&mm->mm_count) <= 0);
>  
>  	mmdrop(mm);
>  }
> 
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364

-- 
Michal Hocko
SUSE Labs
