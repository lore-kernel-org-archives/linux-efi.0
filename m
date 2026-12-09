Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796853636;
	b=kGnb9Ep25tCwRqDBIoYHmFhtKEkKDIMlwGTv7j0+xA1ItSNGVsqCY25ulrh84KBFXtyg
	 NT5sexZI/5ZkrI0sozGul9liuGNjX4xMMW1SDP3cDc3JCJ0Rl4SfMUOP3n3JyP3fG9cUO
	 NwEKgVrES68FGBZ9VDIuJ4Hb6FkiOBxPpvNmaObUWDtClHjZ4ReRx4+isOPUVq+bJQT4T
	 lqxiY8b/o9M6Qb9J9IDD+qtpLl9ksw7d6WnwlBmwI+06KGw1v3J81zCrpBVTQlCriPgH0
	 1xYhT04U7YEeOX8KklRmSlnKWT0V0ubWxAVQbw+gRuQ0p0h+3xuTidCprEWdFduJWYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796853636;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=60LTTC9bDxfTMVK0Wb2YUPdZ/XtN9mk6vVcWrm4fvE0=;
	b=p5tg7e6GIuEwUc1OIOAhuykHDBb/hWcOibVlDH1QCXGpKMyUe2WHNC6WL6o2YVcdEJDq
	 Vkf8iIdsGAZ4Pswrv0MCPL6n9foZIcQoCyQ3TpKE9ii53OBhH9FzinWLD952Ki7ZTaWw2
	 /Jlkxl65843KUIeptAQpJkkxk3BqLCwzqQSOo+7KkIKD21xsjSrIpl9dCYsB5tny8xNch
	 SS7WtDnfaya+pWw7ptvJSyPXDhuO09WnevNqyGT6RAeN6FqAp91HukSP/Qy6+CNpLoi34
	 NnajGAlw1fkJHAkh6LxbsDPIn6t3S307wnEg3d3iDc7oMaMm48AhgiiZ0WK7e53Gx+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fhxqcNub;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44906606A31D
	for <linux-efi@vger.kernel.org>; Wed,  9 Dec 2026 22:00:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fhxqcNub
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3475E1F00A14;
	Wed,  9 Dec 2026 22:00:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796853635;
	bh=60LTTC9bDxfTMVK0Wb2YUPdZ/XtN9mk6vVcWrm4fvE0=;
	h=Date:From:To:Cc:Subject;
	b=fhxqcNubyPGLdSVfLloUmQFDDDgg8I8XvrrbrpKHmkoC89Gq6RnzkWdgOecpct00C
	 4NTBW7zI4bssTHLSumhC2ROAQCUwSJEXtJx07j19lmUMoBMutYKqadYDE5g/ZGOFBA
	 t/n/9ptQkCit2juweinYIgcVco8LlFq1plW1pkYjUNG/1BAPGhKd039hvdv6Xn6VuQ
	 5a2RZ8eKadt/GvTVqzSwVWc7aywIYFY1rdyQzsISwfgM21RsStR78E3b2MIQrh4oOq
	 UjmHmJvrmQI0AyWRHWFK6Hl996mtLaNcczJ6PO0QyhMxMUWMxq0UqcDEtatpn+udru
	 iYExsP2e8R3sw==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id BA285780043;
	Wed,  9 Dec 2026 17:00:34 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Wed, 09 Dec 2026 17:00:34 -0500
X-ME-Sender: <xms:gs8Za1-LEIPiV_KlNlQgPfy-SUTv3ViJ_0qj9g_i9IdpkS6KsiVIgQ>
    <xme:gs8Za0iFZWQmltvl8RUIYmccgrIk54veBe808svL7NQAkZIaHliRFgJRqfPz5-Sey
    CKESUigVps2zB5kpqaMak_wzWhuDCCpr_7T8YfQI1YeefCYwISSATKa>
X-ME-Proxy-Cause: dmFkZTExS02TUr/3uDCkJKNIalRADLLJR8com41Mr1tTuk04ZTi/YkIcpK7MLGT3l801ad
    Jm0wPeFIWvYFMU2pFrhwIJiQvPT5qyFQvm8wvqP4yol0nbd22HEB07iYKF/jTnCZraYx7Q
    mk80qTlqzJwMwQwUDetV/oty6cvqfVWSlpD8b21nPEZmcxZ+Akla+0W6sCzBKIZA3TaduD
    MwJTpmcBa73Hvdf64yEqqEuWLnIcDtkuMDbA5QRmBT8lb0jXPM93hTdYIRGVhrcjwTXr2M
    fZzBREoLOsxkk0Y9xW/R4Ifzq2xu0SOmGz65RcbYSJ2O5/bTDc+tySla4NP1GeAPSq95i1
    7kCKUqgpl/dXu45hmJQ3t5LuIaimYp4yG91fiYzaNzLDfIYMK/XSreYnf4+CMWjbJHRZHh
    cpDEsRhdXeZ2Uwu7oHPM1Vj75nZG5zRjiyP0uKgLQmelFMmrUkgaVv0Jfa2z7C50t0Kodi
    izJP4q5z+Q+hDGYo9evRS6xudLnWv9AaCs667vCpqPPB95FSgWRDPU1pYtLI7kbztct71A
    KGS3EtnhYkZm0l6KmBM5f0/1I+5dHr5zKzTfJYojHBPAIhJ488SdYsR5s7PwIc7GCW/+Gr
    WN3cD/b+1MFnU92Dkifa4/abFHR2T4CO3tQuzVbTppqBJRyNGIWkUKZZ2OAQ
X-ME-Proxy: <xmx:gs8Za3hFYet3xqAI7fuYyEUBwiKoW8LXATjAMjWvuh2nPz7N1xivFQ>
    <xmx:gs8Za82gNMJrdgz0v7PKCr0SEbRsvHMEEKPs0c8WUYG9zbW-xrplYw>
    <xmx:gs8Za9btRY8u4iurSURLr5_4srq9Vony6QhuFgskKVrIQVsOGY7G6g>
    <xmx:gs8Za679SJvEwZoZereg3sNP8hdcJ9mrjdW6B_HVe8AQsUDCDYwg2w>
    <xmx:gs8ZazL4YtEj7wl1SLonju77TNUqy9yT2DIVqaCE2rXVj-89n-KD8uK0>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 72748F60088; Wed,  9 Dec 2026 17:00:34 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AKe_6UP43yc7
Date: Wed, 09 Dec 2026 17:00:14 -0500
From: "Chris Mason" <mason@kernel.org>
To: akpm@linux-foundation.org, david@kernel.org, ljs@kernel.org,
 linux-mm@kvack.org
Cc: liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, surenb@google.com,
 mhocko@suse.com, jannh@google.com, pfalcato@suse.de, shakeel.butt@linux.dev,
 oleg@redhat.com, kees@kernel.org, peterz@infradead.org, mingo@redhat.com,
 juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com,
 rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
 vschneid@redhat.com, kprateek.nayak@amd.com, tglx@kernel.org, bp@alien8.de,
 dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com,
 ning.sun@intel.com, ardb@kernel.org, ilias.apalodimas@linaro.org,
 tboot-devel@lists.sourceforge.net, linux-efi@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Message-Id: <20261209214808.21440-1-mason@kernel.org>
Subject: [PATCH] mm: make mm_count an atomic_long_t
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Once an mm_struct has more than 2^32 references, mmdrop() frees it
while it's still in use.

mm_count is a 32-bit atomic_t that mmgrab() doesn't check for overflow.
Files like /proc/<pid>/mem hold a reference to the mm while open:

    open 2^32 such files
      proc_mem_open()
        mmgrab()               /* mm_count wraps back to 1 */
    close one of them
      mem_release()
        mmdrop()               /* mm_count drops to 0 */
          __mmdrop()           /* frees the mm while it's in use */

The fix used here is to widen mm_count to 64 bits on 64-bit kernels.

Fixes: 6d08f2c71397 ("proc: make sure mem_open() doesn't pin the target's memory")
Signed-off-by: Chris Mason <mason@kernel.org>
---
This is an AI generated fix, on top of v7.4-rc6.

 arch/x86/kernel/tboot.c    | 2 +-
 drivers/firmware/efi/efi.c | 2 +-
 fs/proc/task_nommu.c       | 4 ++--
 include/linux/mm_types.h   | 5 ++++-
 include/linux/sched/mm.h   | 8 ++++----
 kernel/fork.c              | 2 +-
 mm/debug.c                 | 4 ++--
 mm/init-mm.c               | 2 +-
 mm/mmap_lock.c             | 2 +-
 mm/mmu_notifier.c          | 4 ++--
 10 files changed, 19 insertions(+), 16 deletions(-)

diff --git a/arch/x86/kernel/tboot.c b/arch/x86/kernel/tboot.c
index 46b8f1f16676e..f60bf3a606c70 100644
--- a/arch/x86/kernel/tboot.c
+++ b/arch/x86/kernel/tboot.c
@@ -98,7 +98,7 @@ static struct mm_struct tboot_mm = {
 	.mm_mt          = MTREE_INIT_EXT(mm_mt, MM_MT_FLAGS, tboot_mm.mmap_lock),
 	.pgd            = swapper_pg_dir,
 	.mm_users       = ATOMIC_INIT(2),
-	.mm_count       = ATOMIC_INIT(1),
+	.mm_count       = ATOMIC_LONG_INIT(1),
 	.write_protect_seq = SEQCNT_ZERO(tboot_mm.write_protect_seq),
 	MMAP_LOCK_INITIALIZER(init_mm)
 	.page_table_lock =  __SPIN_LOCK_UNLOCKED(init_mm.page_table_lock),
diff --git a/drivers/firmware/efi/efi.c b/drivers/firmware/efi/efi.c
index 355d4cb0404e6..40c4df39a28be 100644
--- a/drivers/firmware/efi/efi.c
+++ b/drivers/firmware/efi/efi.c
@@ -62,7 +62,7 @@ extern unsigned long primary_display_table;
 struct mm_struct efi_mm = {
 	.mm_mt			= MTREE_INIT_EXT(mm_mt, MM_MT_FLAGS, efi_mm.mmap_lock),
 	.mm_users		= ATOMIC_INIT(2),
-	.mm_count		= ATOMIC_INIT(1),
+	.mm_count		= ATOMIC_LONG_INIT(1),
 	.write_protect_seq      = SEQCNT_ZERO(efi_mm.write_protect_seq),
 	MMAP_LOCK_INITIALIZER(efi_mm)
 	.page_table_lock	= __SPIN_LOCK_UNLOCKED(efi_mm.page_table_lock),
diff --git a/fs/proc/task_nommu.c b/fs/proc/task_nommu.c
index d362919f4f688..6873040da5bac 100644
--- a/fs/proc/task_nommu.c
+++ b/fs/proc/task_nommu.c
@@ -37,7 +37,7 @@ void task_mem(struct seq_file *m, struct mm_struct *mm)
 			size = vma->vm_end - vma->vm_start;
 		}
 
-		if (atomic_read(&mm->mm_count) > 1 ||
+		if (atomic_long_read(&mm->mm_count) > 1 ||
 		    is_nommu_shared_mapping(vma->vm_flags)) {
 			sbytes += size;
 		} else {
@@ -47,7 +47,7 @@ void task_mem(struct seq_file *m, struct mm_struct *mm)
 		}
 	}
 
-	if (atomic_read(&mm->mm_count) > 1)
+	if (atomic_long_read(&mm->mm_count) > 1)
 		sbytes += kobjsize(mm);
 	else
 		bytes += kobjsize(mm);
diff --git a/include/linux/mm_types.h b/include/linux/mm_types.h
index 1ed35d258d2e3..8bed6e47bd1dc 100644
--- a/include/linux/mm_types.h
+++ b/include/linux/mm_types.h
@@ -1224,8 +1224,11 @@ struct mm_struct {
 			 *
 			 * Use mmgrab()/mmdrop() to modify. When this drops to
 			 * 0, the &struct mm_struct is freed.
+			 *
+			 * User space can take more references than fit in an
+			 * int, for example by opening files in /proc/<pid>/.
 			 */
-			atomic_t mm_count;
+			atomic_long_t mm_count;
 		} ____cacheline_aligned_in_smp;
 
 		struct maple_tree mm_mt;
diff --git a/include/linux/sched/mm.h b/include/linux/sched/mm.h
index d7c6a942aa7e0..2e5ca2b4d61b4 100644
--- a/include/linux/sched/mm.h
+++ b/include/linux/sched/mm.h
@@ -34,7 +34,7 @@ extern struct mm_struct *mm_alloc(void);
  */
 static inline void mmgrab(struct mm_struct *mm)
 {
-	atomic_inc(&mm->mm_count);
+	atomic_long_inc(&mm->mm_count);
 }
 
 static inline void smp_mb__after_mmgrab(void)
@@ -47,11 +47,11 @@ extern void __mmdrop(struct mm_struct *mm);
 static inline void mmdrop(struct mm_struct *mm)
 {
 	/*
-	 * The implicit full barrier implied by atomic_dec_and_test() is
+	 * The implicit full barrier implied by atomic_long_dec_and_test() is
 	 * required by the membarrier system call before returning to
 	 * user-space, after storing to rq->curr.
 	 */
-	if (unlikely(atomic_dec_and_test(&mm->mm_count)))
+	if (unlikely(atomic_long_dec_and_test(&mm->mm_count)))
 		__mmdrop(mm);
 }
 
@@ -74,7 +74,7 @@ static inline void __mmdrop_delayed(struct rcu_head *rhp)
 static inline void mmdrop_sched(struct mm_struct *mm)
 {
 	/* Provides a full memory barrier. See mmdrop() */
-	if (atomic_dec_and_test(&mm->mm_count))
+	if (atomic_long_dec_and_test(&mm->mm_count))
 		call_rcu(&mm->delayed_drop, __mmdrop_delayed);
 }
 #else
diff --git a/kernel/fork.c b/kernel/fork.c
index 6d7ca36f26117..e49df08f2d133 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -1076,7 +1076,7 @@ static struct mm_struct *mm_init(struct mm_struct *mm, struct task_struct *p)
 	mt_init_flags(&mm->mm_mt, MM_MT_FLAGS);
 	mt_set_external_lock(&mm->mm_mt, &mm->mmap_lock);
 	atomic_set(&mm->mm_users, 1);
-	atomic_set(&mm->mm_count, 1);
+	atomic_long_set(&mm->mm_count, 1);
 	seqcount_init(&mm->write_protect_seq);
 	mmap_init_lock(mm);
 	INIT_LIST_HEAD(&mm->mmlist);
diff --git a/mm/debug.c b/mm/debug.c
index 655e6bcc0e8d9..d000878154fec 100644
--- a/mm/debug.c
+++ b/mm/debug.c
@@ -172,7 +172,7 @@ void dump_mm(const struct mm_struct *mm)
 {
 	pr_emerg("mm %px task_size %lu\n"
 		"mmap_base %lu mmap_legacy_base %lu\n"
-		"pgd %px mm_users %d mm_count %d pgtables_bytes %lu map_count %d\n"
+		"pgd %px mm_users %d mm_count %ld pgtables_bytes %lu map_count %d\n"
 		"hiwater_rss %lx hiwater_vm %lx total_vm %lx locked_vm %lx\n"
 		"pinned_vm %llx data_vm %lx exec_vm %lx stack_vm %lx\n"
 		"start_code %lx end_code %lx start_data %lx end_data %lx\n"
@@ -198,7 +198,7 @@ void dump_mm(const struct mm_struct *mm)
 		mm, mm->task_size,
 		mm->mmap_base, mm->mmap_legacy_base,
 		mm->pgd, atomic_read(&mm->mm_users),
-		atomic_read(&mm->mm_count),
+		atomic_long_read(&mm->mm_count),
 		mm_pgtables_bytes(mm),
 		mm->map_count,
 		mm->hiwater_rss, mm->hiwater_vm, mm->total_vm, mm->locked_vm,
diff --git a/mm/init-mm.c b/mm/init-mm.c
index a1bb2c2d0284a..c48d3b1b0af65 100644
--- a/mm/init-mm.c
+++ b/mm/init-mm.c
@@ -33,7 +33,7 @@ struct mm_struct init_mm = {
 	.mm_mt		= MTREE_INIT_EXT(mm_mt, MM_MT_FLAGS, init_mm.mmap_lock),
 	.pgd		= swapper_pg_dir,
 	.mm_users	= ATOMIC_INIT(2),
-	.mm_count	= ATOMIC_INIT(1),
+	.mm_count	= ATOMIC_LONG_INIT(1),
 	.write_protect_seq = SEQCNT_ZERO(init_mm.write_protect_seq),
 	MMAP_LOCK_INITIALIZER(init_mm)
 	.page_table_lock =  __SPIN_LOCK_UNLOCKED(init_mm.page_table_lock),
diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
index 9f2c66df0a896..e569dfa2f8f21 100644
--- a/mm/mmap_lock.c
+++ b/mm/mmap_lock.c
@@ -569,7 +569,7 @@ static void mmdrop_async_fn(struct work_struct *work)
 
 void mmdrop_async(struct mm_struct *mm)
 {
-	if (unlikely(atomic_dec_and_test(&mm->mm_count))) {
+	if (unlikely(atomic_long_dec_and_test(&mm->mm_count))) {
 		INIT_WORK(&mm->async_put_work, mmdrop_async_fn);
 		schedule_work(&mm->async_put_work);
 	}
diff --git a/mm/mmu_notifier.c b/mm/mmu_notifier.c
index a7bae5de5fedc..dbd179630bc86 100644
--- a/mm/mmu_notifier.c
+++ b/mm/mmu_notifier.c
@@ -852,7 +852,7 @@ void __mmu_notifier_subscriptions_destroy(struct mm_struct *mm)
 void mmu_notifier_unregister(struct mmu_notifier *subscription,
 			     struct mm_struct *mm)
 {
-	BUG_ON(atomic_read(&mm->mm_count) <= 0);
+	BUG_ON(atomic_long_read(&mm->mm_count) <= 0);
 
 	if (!hlist_unhashed(&subscription->hlist)) {
 		/*
@@ -885,7 +885,7 @@ void mmu_notifier_unregister(struct mmu_notifier *subscription,
 	 */
 	synchronize_srcu(&srcu);
 
-	BUG_ON(atomic_read(&mm->mm_count) <= 0);
+	BUG_ON(atomic_long_read(&mm->mm_count) <= 0);
 
 	mmdrop(mm);
 }

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
