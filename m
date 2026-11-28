Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795903057;
	b=naAO0d42Mlf//BP8ILEKHVlKBY6e1Tb+osX9axWFnC38/1TlbVV3V7zexozS6R6aXwcB
	 xRnFTdUZebgesVl4wJCMh5qd74Hd1/LdwiNQu6x/QYfLnHW5VKYgxGbiEYSPhsIVZiD+r
	 YP/3xWF2740BEth00PvKHER9bLM4rV5AaIcLQwGANniuq7gSujYAA3XUTeykmzQvfgie+
	 ZHPaMG5053CMVCAGUhIVSVju6aVV6HFEmFxg1PuhkzgmFex7eeElrSC1yZAETp6AY6lPw
	 jD9Vf5UUTIyiC9zzTOBErGvTAs1Yl/ejnyOGcz/vPqhIhERJVrqB8OHVv/uJzT+SR4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795903057;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/vTrtd+HVvrczc1TTQ69xtzTxdZwSLfnMUSvU2qaPDs=;
	b=oF/9Ceu8wExFIJWHStPQ4z9dn5btuBwA/CKlURElL8FYCW1C7Ut4Inp2HzPn1j+Fg6yb
	 qp+BRCA0a8hDIOjcTk4nNFitVhT4G3USvAzgjC3isGOISDrnV0sjK/BiNWaeEhWZZYeLY
	 LXeReYZu1e4smrfW1ByFxBHJDeAdVi0KuDmzzC7HWP/pSc6+DsEBkAznzUqVNfyYTI/ou
	 YzdTIERHGNPWjY2vVvKpb7tdS7Lb6V0lqcyb1e4r5nHQNQDgo1IABN27oIGQ0vPY4ywRX
	 tTKYQLJNpqBrKTlix1VC26FRvDCj2dL1e07yO1GxH3BMZ0RoOqWYMHElS6CQ7LSbYTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gaTdlJwt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 8F18C606A31C;
	Sat, 28 Nov 2026 21:57:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gaTdlJwt
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B8EC61F00899;
	Sat, 28 Nov 2026 21:57:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795903057;
	bh=/vTrtd+HVvrczc1TTQ69xtzTxdZwSLfnMUSvU2qaPDs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gaTdlJwtGvaz1RNRBbKkQhL7T2RWIp/pyJLXu4lnVKWKsW9P5OA5iha43z+dP4XUf
	 UNzJeho4m3Rn1uC/0DArU5Q3u4H3kYjI0SY+6j3HOVAi8IN231CX0rU4iQQjTAoxAF
	 EAhELKYWe87c1MJnOOALISSRVtg6/mQHwSMNjp85uSbP5jiGMQRTIPoFK8n4JVXIY4
	 RN8G9K3JUbjM9Pge4yWye7X+LKOI7Izsq0iTlLlXjYQx3uuWweF2x4ntiS/Qn0IpoN
	 KmmGGrvtlH//LCGct9yR3XuDAr36ZXW37BK0zxGhhqllYkA+sJHttVDzlcmVErCwhu
	 yX+b1QKAAyvWQ==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	dm-devel@lists.linux.dev,
	linux-crypto@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	Ahmad Fatoum <a.fatoum@pengutronix.de>,
	Alasdair Kergon <agk@redhat.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	David Gstir <david@sigma-star.at>,
	David Howells <dhowells@redhat.com>,
	David Laight <david.laight.linux@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	David Woodhouse <dwmw2@infradead.org>,
	Eric Biggers <ebiggers@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Ignat Korchagin <ignat@linux.win>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	James Prestwood <prestwoj@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan Corbet <corbet@lwn.net>,
	Jonathan McDowell <noodles@meta.com>,
	Lukas Wunner <lukas@wunner.de>,
	=?UTF-8?q?Marek=20Beh=C3=BAn?= <kabel@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Sumit Garg <sumit.garg@kernel.org>
Subject: [PATCH v6 16/18] KEYS: trusted: Add asymmetric key operations
Date: Sat, 28 Nov 2026 23:56:18 +0200
Message-ID: <20261128215621.2253928-17-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128215621.2253928-1-jarkko@kernel.org>
References: <20261128215621.2253928-1-jarkko@kernel.org>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Allow trust source backends to expose hardware-protected asymmetric keys
through KEYCTL_PKEY_* without exposing private key material in plaintext
or requiring direct userspace access to the underlying hardware device.

Add optional asymmetric key callbacks (asym_query, asym_eds_op, and
asym_verify_signature) to struct trusted_key_ops and wire them to
key_type_trusted in trusted_core via static calls when a backend
provides them, reusing trusted-key backend selection, authorization
options, and wrapped blob handling.

Gate the support with CONFIG_TRUSTED_KEYS_ASYMMETRIC, exposed when a
backend selects HAVE_TRUSTED_KEYS_ASYMMETRIC.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/keys/trusted-type.h               |  49 ++++++---
 security/keys/trusted-keys/Kconfig        |  14 +++
 security/keys/trusted-keys/trusted_core.c | 121 ++++++++++++++++++++++
 3 files changed, 170 insertions(+), 14 deletions(-)

diff --git a/include/keys/trusted-type.h b/include/keys/trusted-type.h
index 6b31b66c0d35..93e00b6947f0 100644
--- a/include/keys/trusted-type.h
+++ b/include/keys/trusted-type.h
@@ -27,6 +27,9 @@
 #define MAX_PCRINFO_SIZE		64
 #define MAX_DIGEST_SIZE			64
 
+struct kernel_pkey_params;
+struct kernel_pkey_query;
+
 /**
  * struct trusted_key_payload - In-kernel representation of a trusted key
  * @rcu:	RCU head for deferred payload reclamation on key update.
@@ -56,26 +59,44 @@ struct trusted_key_options {
 	void *private;
 };
 
+/**
+ * struct trusted_key_ops - Trust source backend operations
+ * @migratable:			Default migratability flag for newly sealed
+ *				symmetric keys (%1 if resealing is supported).
+ * @init:			Initialize the trust source backend.
+ * @seal:			Seal @p->key into @p->blob for ``"new"`` and
+ *				``"update"`` commands.
+ * @unseal:			Unseal a symmetric @p->blob into @p->key, or
+ *				validate and populate @p->private for an
+ *				asymmetric key blob (``p->key_len == 0``).
+ * @get_random:			Optional callback to draw @key_len random bytes
+ *				from the trust source RNG.
+ * @asym_query:			Optional callback to query asymmetric key size,
+ *				buffer bounds, and supported operations.
+ * @asym_eds_op:		Optional callback to encrypt, decrypt, or sign
+ *				with an asymmetric trusted key.
+ * @asym_verify_signature:	Optional callback to verify a signature with an
+ *				asymmetric trusted key.
+ * @exit:			Tear down the trust source backend.
+ *
+ * A backend that supports asymmetric keys provides @asym_query, @asym_eds_op,
+ * and @asym_verify_signature, and selects %CONFIG_HAVE_TRUSTED_KEYS_ASYMMETRIC.
+ */
 struct trusted_key_ops {
-	/*
-	 * flag to indicate if trusted key implementation supports migration
-	 * or not.
-	 */
 	unsigned char migratable;
-
-	/* Initialize key interface. */
 	int (*init)(void);
-
-	/* Seal a key. */
 	int (*seal)(struct trusted_key_payload *p, char *datablob);
-
-	/* Unseal a key. */
 	int (*unseal)(struct trusted_key_payload *p, char *datablob);
-
-	/* Optional: Get a randomized key. */
 	int (*get_random)(unsigned char *key, size_t key_len);
-
-	/* Exit key interface. */
+	int (*asym_query)(const struct trusted_key_payload *p,
+			  const struct kernel_pkey_params *params,
+			  struct kernel_pkey_query *info);
+	int (*asym_eds_op)(const struct trusted_key_payload *p,
+			   struct kernel_pkey_params *params,
+			   const void *in, void *out);
+	int (*asym_verify_signature)(const struct trusted_key_payload *p,
+				     struct kernel_pkey_params *params,
+				     const void *in, const void *in2);
 	void (*exit)(void);
 };
 
diff --git a/security/keys/trusted-keys/Kconfig b/security/keys/trusted-keys/Kconfig
index e5a4a53aeab2..30b49460c3d9 100644
--- a/security/keys/trusted-keys/Kconfig
+++ b/security/keys/trusted-keys/Kconfig
@@ -4,6 +4,20 @@ config HAVE_TRUSTED_KEYS
 config HAVE_TRUSTED_KEYS_DEBUG
 	bool
 
+config HAVE_TRUSTED_KEYS_ASYMMETRIC
+	bool
+
+config TRUSTED_KEYS_ASYMMETRIC
+	bool "Asymmetric trusted keys"
+	depends on HAVE_TRUSTED_KEYS_ASYMMETRIC
+	default y
+	select KEYCTL_PKEY
+	help
+	  Allow trusted key backends that support asymmetric keys to load
+	  public/private key blobs and expose them through the keyctl
+	  public-key operations (query, encrypt, decrypt, sign, and verify)
+	  without changing support for sealed symmetric keys.
+
 config TRUSTED_KEYS_DEBUG
 	bool "Debug trusted keys"
 	depends on HAVE_TRUSTED_KEYS_DEBUG
diff --git a/security/keys/trusted-keys/trusted_core.c b/security/keys/trusted-keys/trusted_core.c
index 1db6497ba297..6f96a1ab2de0 100644
--- a/security/keys/trusted-keys/trusted_core.c
+++ b/security/keys/trusted-keys/trusted_core.c
@@ -6,6 +6,44 @@
  * See Documentation/security/keys/trusted-encrypted.rst
  */
 
+/**
+ * DOC: Asymmetric Trusted Keys
+ *
+ * When ``CONFIG_TRUSTED_KEYS_ASYMMETRIC`` is enabled, a trust source backend
+ * that selects ``CONFIG_HAVE_TRUSTED_KEYS_ASYMMETRIC`` can load hardware-bound
+ * asymmetric key blobs through the ``trusted`` key type and expose public-key
+ * operations via ``KEYCTL_PKEY_QUERY``, ``KEYCTL_PKEY_ENCRYPT``,
+ * ``KEYCTL_PKEY_DECRYPT``, ``KEYCTL_PKEY_SIGN``, and ``KEYCTL_PKEY_VERIFY``.
+ *
+ * Keeping the private portion sealed to a hardware root of trust prevents
+ * private key material from residing in plaintext on disk or in kernel memory.
+ * A privileged provisioning agent can load the wrapped key blob once into a
+ * kernel keyring and grant unprivileged or sandboxed consumers (such as
+ * network authentication daemons like ``iwd``, TLS endpoints, or UEFI Secure
+ * Boot Machine Owner Key signing tools) controlled cryptographic use of the
+ * key without exposing the underlying hardware device node (for example
+ * ``/dev/tpm0`` or ``/dev/tpmrm0``) or requiring a userspace PKCS#11 daemon.
+ *
+ * Wiring public-key callbacks onto ``key_type_trusted`` rather than adding a
+ * separate ``key_type_asymmetric`` subtype reuses ``trusted`` trust-source
+ * selection (``trusted.source=``), backend lifecycle, authorization and policy
+ * option parsing, and wrapped blob serialization. Factoring public-key
+ * ``keyctl`` dispatch behind ``CONFIG_KEYCTL_PKEY`` also lets systems enable
+ * hardware-backed asymmetric ``trusted`` keys without enabling software
+ * asymmetric private-key operations (``CONFIG_ASYMMETRIC_KEY_PKEY``).
+ *
+ * Asymmetric ``trusted`` keys are instantiated via
+ * ``"load <hex_blob> [options]"`` with ``key_len == 0``, ``migratable == 0``,
+ * the wrapped blob in ``payload->blob``, and parsed backend metadata in
+ * ``payload->private``. In-kernel symmetric consumers (``dm-crypt``,
+ * ``encrypted-keys``, ``af_alg``, and ``KEYCTL_UPDATE`` resealing) reject
+ * payloads with ``key_len == 0``. Exporting the wrapped blob via
+ * ``KEYCTL_READ`` requires ``read`` permission on the key, whereas
+ * ``KEYCTL_PKEY_*`` operations require only ``search`` permission
+ * (``KEY_NEED_SEARCH``), allowing a consumer to sign or decrypt without being
+ * able to read out the wrapped key blob.
+ */
+
 #include <keys/user-type.h>
 #include <keys/trusted-type.h>
 #include <keys/trusted_tee.h>
@@ -18,6 +56,7 @@
 #include <linux/hex.h>
 #include <linux/init.h>
 #include <linux/key-type.h>
+#include <linux/keyctl.h>
 #include <linux/module.h>
 #include <linux/parser.h>
 #include <linux/random.h>
@@ -64,6 +103,14 @@ DEFINE_STATIC_CALL_NULL(trusted_key_unseal,
 			*trusted_key_sources[0].ops->unseal);
 DEFINE_STATIC_CALL_NULL(trusted_key_get_random,
 			*trusted_key_sources[0].ops->get_random);
+#ifdef CONFIG_TRUSTED_KEYS_ASYMMETRIC
+DEFINE_STATIC_CALL_NULL(trusted_key_asym_query,
+			*trusted_key_sources[0].ops->asym_query);
+DEFINE_STATIC_CALL_NULL(trusted_key_asym_eds_op,
+			*trusted_key_sources[0].ops->asym_eds_op);
+DEFINE_STATIC_CALL_NULL(trusted_key_asym_verify_signature,
+			*trusted_key_sources[0].ops->asym_verify_signature);
+#endif
 static void (*trusted_key_exit)(void);
 static unsigned char migratable __ro_after_init;
 
@@ -333,6 +380,78 @@ static void trusted_destroy(struct key *key)
 	trusted_payload_free(key->payload.data[0]);
 }
 
+#ifdef CONFIG_TRUSTED_KEYS_ASYMMETRIC
+static int trusted_asym_query(const struct kernel_pkey_params *params,
+			      struct kernel_pkey_query *info)
+{
+	const struct trusted_key_payload *p;
+
+	p = dereference_key_locked(params->key);
+	if (!p || p->key_len || !p->private)
+		return -EOPNOTSUPP;
+
+	return static_call(trusted_key_asym_query)(p, params, info);
+}
+
+static int trusted_asym_eds_op(struct kernel_pkey_params *params,
+			       const void *in, void *out)
+{
+	const struct trusted_key_payload *p;
+
+	p = dereference_key_locked(params->key);
+	if (!p || p->key_len || !p->private)
+		return -EOPNOTSUPP;
+
+	return static_call(trusted_key_asym_eds_op)(p, params, in, out);
+}
+
+static int trusted_asym_verify_signature(struct kernel_pkey_params *params,
+					 const void *in, const void *in2)
+{
+	const struct trusted_key_payload *p;
+
+	p = dereference_key_locked(params->key);
+	if (!p || p->key_len || !p->private)
+		return -EOPNOTSUPP;
+
+	return static_call(trusted_key_asym_verify_signature)(p, params,
+							      in, in2);
+}
+
+static void trusted_asym_init(const struct trusted_key_ops *ops)
+{
+	if (!ops->asym_query || !ops->asym_eds_op ||
+	    !ops->asym_verify_signature)
+		return;
+
+	static_call_update(trusted_key_asym_query, ops->asym_query);
+	static_call_update(trusted_key_asym_eds_op, ops->asym_eds_op);
+	static_call_update(trusted_key_asym_verify_signature,
+			   ops->asym_verify_signature);
+	key_type_trusted.asym_query = trusted_asym_query;
+	key_type_trusted.asym_eds_op = trusted_asym_eds_op;
+	key_type_trusted.asym_verify_signature = trusted_asym_verify_signature;
+}
+
+static void trusted_asym_reset(void)
+{
+	static_call_update(trusted_key_asym_query, NULL);
+	static_call_update(trusted_key_asym_eds_op, NULL);
+	static_call_update(trusted_key_asym_verify_signature, NULL);
+	key_type_trusted.asym_query = NULL;
+	key_type_trusted.asym_eds_op = NULL;
+	key_type_trusted.asym_verify_signature = NULL;
+}
+#else
+static inline void trusted_asym_init(const struct trusted_key_ops *ops)
+{
+}
+
+static inline void trusted_asym_reset(void)
+{
+}
+#endif
+
 struct key_type key_type_trusted = {
 	.name = "trusted",
 	.instantiate = trusted_instantiate,
@@ -384,6 +503,7 @@ static int __init init_trusted(void)
 		static_call_update(trusted_key_seal, trusted_key_sources[i].ops->seal);
 		static_call_update(trusted_key_unseal, trusted_key_sources[i].ops->unseal);
 		static_call_update(trusted_key_get_random, get_random);
+		trusted_asym_init(trusted_key_sources[i].ops);
 		migratable = trusted_key_sources[i].ops->migratable;
 
 		ret = trusted_key_sources[i].ops->init();
@@ -393,6 +513,7 @@ static int __init init_trusted(void)
 			static_call_update(trusted_key_seal, NULL);
 			static_call_update(trusted_key_unseal, NULL);
 			static_call_update(trusted_key_get_random, NULL);
+			trusted_asym_reset();
 			migratable = 0;
 		}
 
-- 
2.47.3

