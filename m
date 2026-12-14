Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797250167;
	b=Y0vOi6kTuwhcnPCLQkR6cTY4gltq0THj5YylsvBHEnwsmwpNwqWQW+03pEXs8Rlezjbx
	 p1C7zN090UdhyjYehbyaQfkzyMWZiL1F1z+St+2BlSDcMIrFfVEOiDOMEV5do6ilH/vaN
	 z6F5FpjLq5kbYcZFJqLqAcauLL605jM70yCIuUi1oUGM0O2rDH99LjbjNJ1u0G4EBQTAn
	 8DYqcJUoNcpXl0rkSnFVetpZGOtCU4hJrPYs1EnCikQV+oynMNUGtft6yItwwIcG1mr7u
	 eyIaqL2I32rZgv1nF1dx3eEG2pZxbkXdOermc5KlnLLs+qsbeVIlpgDf6MflpoBbgzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250167;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+I68jmznKhv0IIqOzf1poEn/LkgbSwF5A5IysNA6sqQ=;
	b=hsp2wIK6dSP32hdS9YSI4NJar6keciWIijiDI7jJ+caoANZXcDA3fhVLJAOrAdjnFKGf
	 +e7Sxxq8mU3ogV/jj0s6Cl+q9IEKaBrioJvCGUOqCaDM8cWxYy1xLCMtFFbTx7H8DkR80
	 SXmNNkvx1h8Ke4Boa70HGyBgnyEuQdz4sQ73gmi8CPwzlJUIqHQDP94UndGS8fFZc8fR1
	 8nalJnFpAu4cD93GECfwiqiaQl2lLvMJsVN2Jilqd1M/mkdSxfYDPrTVIfnKU8J+03yZv
	 NR4NVsB4nmjonb39uUQ10bsJdknMMk+iH6GNdopETMEj+qcK1qWDFLqasRlql6vDtHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ndtQ492H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D2DC606A31D;
	Mon, 14 Dec 2026 12:09:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ndtQ492H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30DB51F00936;
	Mon, 14 Dec 2026 12:09:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797250167;
	bh=+I68jmznKhv0IIqOzf1poEn/LkgbSwF5A5IysNA6sqQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ndtQ492HUpKEY2Vb/D0PZw5FssQu+467mlz81gH9ppUZbB05kVS5CZ2h3l+GEwwH5
	 /tAX5JSgH5yamPMFWLIjPDSpSxJ6HR/yntIH/hzpr8TTdNk1uOYlTVzUseamnmdemW
	 ubByywNKWw+Y6kh2xZrXGttlTZcVtjq+prnJtFPVnm54WTj+A7eEylw1q+zr4FMm42
	 elTGzYCgrpjxttemyRji+UkiZ8Vex95wWuc9RgybnXarlbNcOwV0H6R7ohms5AB+yH
	 48qqfp6j428HhaY4Bxk2FDgC7s7lDyiHtRdeqsFOWhWga4Dtvgq9sHkRnpttWG4Ygz
	 AOnOrfgw0MFnA==
Date: Mon, 14 Dec 2026 12:09:18 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Chris Mason <mason@kernel.org>
Cc: akpm@linux-foundation.org, david@kernel.org, linux-mm@kvack.org, 
	liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, surenb@google.com, 
	mhocko@suse.com, jannh@google.com, pfalcato@suse.de, shakeel.butt@linux.dev, 
	oleg@redhat.com, kees@kernel.org, peterz@infradead.org, mingo@redhat.com, 
	juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com, 
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, 
	kprateek.nayak@amd.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, ning.sun@intel.com, ardb@kernel.org, 
	ilias.apalodimas@linaro.org, tboot-devel@lists.sourceforge.net, linux-efi@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm: make mm_count an atomic_long_t
Message-ID: <ax_cRK_2PqWFFfrs@gremlin>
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

On Wed, Dec 09, 2026 at 05:00:14PM -0500, Chris Mason wrote:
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

Seems-reasonable, and the VMA locks have taught me respect for overflows :)
so:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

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
Cheers, Lorenzo
